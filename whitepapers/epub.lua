-- epub.lua: EPUB-only adjustments, passed by scripts/render-publications.py.
--
-- 1. The French recap sheets (fiches/*.qmd) are raw Typst, which the EPUB
--    writer drops. Convert them.
-- 2. Unfold <details>: reading apps rarely support it, and a block that wraps
--    headings crosses Pandoc's section boundaries, which is malformed XHTML.
--    The summary becomes a bold paragraph.
-- 3. Pandoc writes English curly quotes whatever the language. Use guillemets
--    in French documents, as the PDF does.

if not FORMAT:match("epub") then return {} end

-- Pandoc's Typst reader evaluates this stand-in for the template component.
local FICHE = [[
#let fiche-recap(title: none, subtitle: none, wp-number: none, points: (), actions: ()) = {
  heading(level: 1)[#title]
  heading(level: 2)[#subtitle]
  list(..points)
  enum(..actions)
}
]]

local function fiche(text)
  local blocks = pandoc.read(FICHE .. text, "typst").blocks
  local title, subtitle, points, actions
  for _, block in ipairs(blocks) do
    if block.t == "Header" and block.level == 1 then title = block.content
    elseif block.t == "Header" then subtitle = block.content
    elseif block.t == "BulletList" then points = block
    elseif block.t == "OrderedList" then actions = block
    end
  end
  if not (title and subtitle and points and actions) then
    error("epub.lua: unexpected fiche-recap structure")
  end
  -- The titles are Typst strings, which the reader does not make typographic.
  local smart = { Str = function(el) return pandoc.Str((el.text:gsub("'", "’"))) end }
  title, subtitle = title:walk(smart), subtitle:walk(smart)
  local function para(inlines, class)
    return pandoc.Div({ pandoc.Para(inlines) }, pandoc.Attr("", { class }))
  end
  return pandoc.Div({
    pandoc.Div({
      para({ pandoc.Str("Fiche récap") }, "fiche-label"),
      para(title, "fiche-title"),
      para(subtitle, "fiche-subtitle"),
    }, pandoc.Attr("", { "fiche-head" })),
    para({ pandoc.Str("Points à retenir") }, "fiche-label"),
    points,
    para({ pandoc.Str("Par où commencer ?") }, "fiche-label"),
    actions,
  }, pandoc.Attr("", { "fiche-recap" }))
end

local function raw_block(el)
  if el.format == "typst" and el.text:match("^%s*#fiche%-recap%(") then
    return fiche(el.text)
  end
end

local function is_fold_tag(html)
  local name = html:match("^%s*</?(%a+)[^<>]*>%s*$")
  return name == "details" or name == "summary"
end

local function unfold(blocks)
  local out, in_summary = pandoc.List(), false
  for _, block in ipairs(blocks) do
    local html = block.t == "RawBlock" and block.format:match("^html") and block.text
    if html and html:match("<summary") then in_summary = true end
    if html and is_fold_tag(html) then
      if html:match("</summary") then in_summary = false end
    elseif in_summary and block.t == "Plain" then
      -- Drop the "(click to expand)" hint, meaningless once unfolded.
      local text = pandoc.utils.stringify(block):gsub("%s*%(cli[cq][^)]*%)", "")
      out:insert(pandoc.Para({ pandoc.Strong(text) }))
    else
      out:insert(block)
    end
  end
  return out
end

local function guillemets(el)
  local open, close = pandoc.Str("«\u{00A0}"), pandoc.Str("\u{00A0}»")
  if el.quotetype == "SingleQuote" then open, close = pandoc.Str("“"), pandoc.Str("”") end
  local out = pandoc.List({ open })
  out:extend(el.content)
  out:insert(close)
  return out
end

function Pandoc(doc)
  doc = doc:walk({ RawBlock = raw_block, Blocks = unfold })
  if pandoc.utils.stringify(doc.meta.lang or ""):match("^fr") then
    doc = doc:walk({ Quoted = guillemets })
  end
  return doc
end
