---
title: "Справочник событий хуков Claude Code: все 33 события, матчеры и схемы"
description: "Полный справочник по всем 33 событиям хуков Claude Code: поля матчеров, схемы входных данных, управление решениями и таймауты по умолчанию, с готовыми примерами JSON для каждого события."
tags: [reference, hooks]
---

# Справочник событий хуков (Hooks events reference)

Полный справочник по всем 33 событиям хуков (hooks) Claude Code: поля сопоставления (matchers), схемы входных данных, управление блокировкой/решениями и таймауты по умолчанию. Источник: официальная документация Anthropic ([hooks reference](https://code.claude.com/docs/en/hooks)), выверено для Claude Code v2.1.284.

Для навыка аудита хуков см. `examples/skills/eval-hooks/SKILL.md`.

См. также: [Автоматизация агентов на основе событий (Event-Driven Agent Automation)](../workflows/event-driven-agents.md) для построения воркфлоу на базе хуков и [Усиление безопасности: хуки запуска (Security Hardening: Startup Hooks)](../security/security-hardening.md#16-startup-hooks-code-execution-before-your-first-prompt) о рисках выполнения произвольного кода через хуки.

---

## Краткий справочник (Quick reference)

| Событие | Когда срабатывает | Поле матчера | Может блокировать? | Таймаут по умолчанию |
|---------|-------------------|--------------|--------------------|----------------------|
| `SessionStart` | Сессия начинается или возобновляется | `source` | Нет | 600 с |
| `Setup` | `--init-only` или `-p --init/--maintenance` | `trigger` | Нет | 600 с |
| `UserPromptSubmit` | Пользователь отправляет промпт | отсутствует | Да | **30 с** |
| `UserPromptExpansion` | Слэш-команда разворачивается в промпт | `command_name` | Да | 600 с |
| `PreToolUse` | Перед выполнением вызова инструмента | `tool_name` | Да | 600 с |
| `PermissionRequest` | Запрос требует решения о правах доступа | `tool_name` | Не через exit 2; только JSON-объект `decision` | 600 с |
| `PermissionDenied` | Классификатор авто-режима отклоняет вызов | `tool_name` | Нет (только retry) | 600 с |
| `PostToolUse` | После успешного завершения инструмента | `tool_name` | Нет (stderr передается Claude) | 600 с |
| `PostToolUseFailure` | После ошибки выполнения инструмента | `tool_name` | Нет | 600 с |
| `PostToolBatch` | После завершения параллельного пакета вызовов | отсутствует | Да (останавливает цикл) | 600 с |
| `Notification` | Claude отправляет системное уведомление | `notification_type` | Нет | 600 с |
| `MessageDisplay` | Потоковый вывод текста сообщения ассистента | отсутствует | Нет | **10 с** |
| `SubagentStart` | Субагент запущен через инструмент Agent | `agent_type` | Нет | 600 с |
| `SubagentStop` | Субагент завершает свою работу | `agent_type` | Да | 600 с |
| `TaskCreated` | Задача создается через TaskCreate | отсутствует | Да | 600 с |
| `TaskCompleted` | Задача помечается как выполненная | отсутствует | Да | 600 с |
| `Stop` | Claude завершает ответ пользователю | отсутствует | Да (продолжает итерацию) | 600 с |
| `StopFailure` | Итерация прервана из-за ошибки API | `error` | Нет (игнорируется) | 600 с |
| `TeammateIdle` | Участник команды агентов переходит в режим ожидания | отсутствует | Да | 600 с |
| `InstructionsLoaded` | Загружен CLAUDE.md или файл правил | `load_reason` | Нет | 600 с |
| `ConfigChange` | Файл конфигурации изменился во время сессии | `source` | Да (кроме `policy_settings`) | 600 с |
| `CwdChanged` | Изменилась текущая рабочая директория | отсутствует | Нет | 600 с |
| `DirectoryAdded` | Директория добавлена через `/add-dir` или SDK | `source` | Нет | 600 с |
| `FileChanged` | Отслеживаемый файл изменился на диске | имя файла (буквально) | Нет | 600 с |
| `WorktreeCreate` | Создается Git worktree | отсутствует | Да (любой ненулевой код) | 600 с |
| `WorktreeRemove` | Удаляется Git worktree | отсутствует | Да (любой ненулевой код отменяет удаление, если папка осталась) | 600 с |
| `PreCompact` | Перед сжатием (компактификацией) контекста | `trigger` | Да | 600 с |
| `PostCompact` | После завершения сжатия контекста | `trigger` | Нет | 600 с |
| `PreModelSwitch` | До применения запрошенного переключения модели | каноническое имя целевой модели | Да | **30 с** |
| `PostModelSwitch` | После смены модели сессии (включая авто-смену) | каноническое имя целевой модели | Нет | **30 с** |
| `Elicitation` | MCP-сервер запрашивает ввод у пользователя | `mcp_server_name` | Да | 600 с |
| `ElicitationResult` | Пользователь ответил на запрос MCP | `mcp_server_name` | Да | 600 с |
| `SessionEnd` | Сессия завершается | `reason` | Нет | **Бюджет 1.5 с** |

**Исключения по таймаутам**: для `command`, `http` и `mcp_tool` значение по умолчанию 600 с снижается до 30 с на событиях `UserPromptSubmit`, `PreModelSwitch` и `PostModelSwitch`, и до 10 с на `MessageDisplay`. Хуки типа `prompt` по умолчанию имеют таймаут 30 с. Хуки типа `agent` — 60 с. У события `SessionEnd` общий бюджет составляет всего 1.5 с; явный параметр `timeout` в конкретном хуке увеличивает общий бюджет до наибольшего заданного значения (до 60 с). Таймауты плагинов бюджет не повышают. Зависший по таймауту хук `PreToolUse` типа `command`, `http` или `mcp_tool` не блокирует вызов инструмента; на `PreModelSwitch` он блокирует переключение.

---

## Значения матчеров по типам событий (Matcher values)

Поле `matcher` фильтрует вызов хука по определенному свойству в зависимости от типа события.

### Инструментальные события: матчер фильтрует по `tool_name`

События: `PreToolUse`, `PostToolUse`, `PostToolUseFailure`, `PermissionRequest`, `PermissionDenied`

Значения: `Bash`, `Edit`, `Write`, `Read`, `Glob`, `Grep`, `Agent`, `WebFetch`, `WebSearch`, `AskUserQuestion`, `ExitPlanMode` и MCP-инструменты в формате `mcp__<server>__<tool>`.

Правила сопоставления (для всех событий с поддержкой матчеров):
- Только буквы, цифры, `_`, `-`, пробелы, `,` и `|`: точная строка или список точных строк, разделенных `|` или `,` (`Edit|Write`, `Edit, Write`). Дефисы в точном наборе поддерживаются начиная с v2.1.195.
- Содержит любые другие символы: неякорное регулярное выражение JavaScript (`mcp__memory__.*`). Паттерн `Edit.*` также совпадет с `NotebookEdit`; для строгого совпадения всей строки используйте якоря `^...$`.
- `"*"`, `""` или отсутствие поля: совпадает со всеми инструментами.
- `FileChanged` и `StopFailure` используют более строгий набор точных символов (только буквы, цифры, `_`, `|`); наличие дефиса, пробела или запятой переводит их в режим регулярного выражения.

Чтобы сопоставить все инструменты конкретного MCP-сервера: `mcp__memory__.*` (суффикс `.*` обязателен; строка `mcp__memory` без него считается точным совпадением и не сработает ни для одного инструмента).

### SessionStart: матчер фильтрует по `source`

| Значение | Когда срабатывает |
|----------|-------------------|
| `startup` | Новая интерактивная сессия |
| `resume` | Флаги `--resume`, `--continue` или команда `/resume` |
| `clear` | Команда `/clear` |
| `compact` | Автоматическая или ручная компактификация |
| `fork` | Ответвленная сессия (forked session) |

### Setup: матчер фильтрует по `trigger`

| Значение | Когда срабатывает |
|----------|-------------------|
| `init` | `claude --init-only` или `claude -p --init` |
| `maintenance` | `claude -p --maintenance` |

### SessionEnd: матчер фильтрует по `reason`

| Значение | Когда срабатывает |
|----------|-------------------|
| `clear` | Команда `/clear` |
| `resume` | Интерактивное переключение через `/resume` |
| `logout` | Пользователь выполнил выход |
| `prompt_input_exit` | Выход при открытом поле ввода промпта |
| `other` | Другие причины завершения |

Значение `bypass_permissions_disabled` было удалено в v2.1.234; удалите его из матчеров `SessionEnd`.

### Notification: матчер фильтрует по `notification_type`

Значения: `permission_prompt`, `idle_prompt`, `auth_success`, `elicitation_dialog`, `elicitation_url_dialog`, `elicitation_complete`, `elicitation_response`, `agent_needs_input`, `agent_completed`, `quota_auto_resume_fired`, `quota_auto_resume_stale`, `quota_auto_resume_disabled`

### SubagentStart / SubagentStop: матчер фильтрует по `agent_type`

Значения: `general-purpose`, `Explore`, `Plan` или имя кастомного агента (значение поля `name` из frontmatter агента, а не имя файла).

### PreCompact / PostCompact: матчер фильтрует по `trigger`

Значения: `manual` (ручной вызов `/compact`), `auto` (автоматическое сжатие при переполнении контекста).

### InstructionsLoaded: матчер фильтрует по `load_reason`

Значения: `session_start`, `nested_traversal`, `path_glob_match`, `include`, `compact`

### ConfigChange: матчер фильтрует по `source`

Значения: `user_settings`, `project_settings`, `local_settings`, `policy_settings`, `skills`

### StopFailure: матчер фильтрует по `error`

Значения: `rate_limit`, `overloaded`, `authentication_failed`, `oauth_org_not_allowed`, `account_on_hold`, `billing_error`, `invalid_request`, `model_not_found`, `server_error`, `max_output_tokens`, `cloud_credential_error` (v2.1.267+), `unknown`

### UserPromptExpansion: матчер фильтрует по `command_name`

Имя команды или навыка в том виде, в каком его ввел пользователь (без начального символа `/`).

### Elicitation / ElicitationResult: матчер фильтрует по `mcp_server_name`

Имя настроенного MCP-сервера в вашей конфигурации.

### DirectoryAdded: матчер фильтрует по `source`

Значения: `slash_command` (`/add-dir`), `register_repo_root` (управляющий запрос SDK)

### PreModelSwitch / PostModelSwitch: матчер фильтрует по целевой канонической модели

Матчер сравнивается с каноническим именем, выведенным из `to_model`, игнорируя суффикс `[1m]`: например `claude-opus-5`, `claude-opus-4-6|claude-opus-5`, `.*opus.*`. Если Claude Code не может определить каноническое имя (например, кастомный ID за шлюзом API), срабатывают все хуки PreModelSwitch независимо от матчера — поэтому блокирующий хук должен дополнительно проверять поле `to_model`.

### FileChanged: матчер = точные имена файлов

Строка разделяется по символу `|`, каждый сегмент регистрируется как буквальное имя файла для отслеживания в текущей директории. Пример: `".envrc|.env"`. В отличие от других событий, регулярные выражения здесь не применяются. Одно и то же значение формирует список наблюдения И фильтрует запуск хуков.

### События без поддержки матчеров

`UserPromptSubmit`, `PostToolBatch`, `Stop`, `TeammateIdle`, `TaskCreated`, `TaskCompleted`, `WorktreeCreate`, `WorktreeRemove`, `CwdChanged`, `MessageDisplay`

Добавление поля `matcher` к этим событиям просто игнорируется.

---

## Поведение кода возврата exit code 2

Код возврата `2` — единственный exit code, который блокирует действие только самим фактом своего завершения. Claude Code считывает JSON из stdout при любом коде возврата, а не только при 0: для событий, использующих стандартную модель решений, валидное JSON-решение (например `permissionDecision: "deny"` или `decision: "block"`) вступает в силу при коде 0 или любом другом ненулевом коде кроме 2; код 2 заблокирует действие, даже если JSON сообщает `allow`. Код возврата 1 без валидного JSON считается неблокирующей ошибкой: действие выполняется, а первая строка stderr выводится в лог транскрипта. Исключение составляют `WorktreeCreate` и `WorktreeRemove`: любой ненулевой код завершает их ошибкой.

| Событие | Что происходит при exit code 2 |
|---------|--------------------------------|
| `PreToolUse` | Блокирует вызов инструмента; stderr передается модели Claude |
| `PermissionRequest` | Не учитывается: запрос прав идет своим чередом, stderr отбрасывается. Запрет оформляется только через объект JSON `decision` |
| `UserPromptSubmit` | Блокирует промпт и удаляет его из контекста |
| `UserPromptExpansion` | Блокирует разворачивание команды |
| `Stop` | Запрещает остановку; заставляет Claude продолжить ход |
| `SubagentStop` | Запрещает остановку субагента |
| `TeammateIdle` | Коллега-агент продолжает работу; stderr передается обратно |
| `TaskCreated` | Откатывает создание задачи; stderr передается обратно |
| `TaskCompleted` | Предотвращает завершение задачи; stderr передается обратно |
| `ConfigChange` | Блокирует изменение конфига (кроме `policy_settings`) |
| `PostToolBatch` | Останавливает цикл агента перед следующим вызовом модели |
| `PreCompact` | Блокирует компактификацию |
| `Elicitation` | Отклоняет запрос MCP |
| `ElicitationResult` | Блокирует отправку ответа (действие заменяется на отказ) |
| `WorktreeCreate` | **Любой** ненулевой код отменяет создание worktree |
| `WorktreeRemove` | **Любой** ненулевой код отменяет удаление, если директория осталась на диске |
| `PreModelSwitch` | Блокирует смену модели и показывает stderr пользователю |
| `PostModelSwitch` | Выводит stderr только пользователю; модель уже переключена |
| `PostToolUse` | Передает stderr модели Claude (инструмент уже отработал) |
| `PostToolUseFailure` | Передает stderr модели Claude |
| `StopFailure` | Полностью игнорируется (вывод и exit code отбрасываются) |
| `SessionEnd` | Выводит stderr только пользователю |
| `SessionStart`, `Setup`, `SubagentStart` | Выводит stderr только пользователю |
| `Notification` | Выводит stderr только пользователю |
| `InstructionsLoaded` | Exit code игнорируется |
| `PermissionDenied` | Exit code и stderr игнорируются |
| `CwdChanged`, `FileChanged` | Выводит stderr только пользователю |
| `DirectoryAdded` | Stderr пишется в debug-лог; директория уже добавлена |
| `PostCompact` | Выводит stderr только пользователю |
| `MessageDisplay` | Исходный текст сообщения отображается без изменений |

---

## Форматы управления решениями (Decision control)

### Поле верхнего уровня `decision`

Используется: `UserPromptSubmit`, `UserPromptExpansion`, `PostToolUse`, `PostToolUseFailure`, `PostToolBatch`, `Stop`, `SubagentStop`, `ConfigChange`, `PreCompact`

```json
{ "decision": "block", "reason": "Объяснение причины блокировки" }
```

Допустимо только значение `"block"`. Чтобы разрешить действие, просто опустите поле `decision`. Для событий `Stop` и `SubagentStop` текст из `reason` становится следующей инструкцией для Claude.

### PreToolUse

Использует расширенный объект `hookSpecificOutput`. При конфликте нескольких хуков действует приоритет: `deny > defer > ask > allow`.

```json
{
  "hookSpecificOutput": {
    "hookEventName": "PreToolUse",
    "permissionDecision": "allow | deny | ask | defer",
    "permissionDecisionReason": "Показывается пользователю (allow/ask) или модели Claude (deny)",
    "updatedInput": { "field": "new value" },
    "additionalContext": "Контекст, добавляемый рядом с результатом инструмента"
  }
}
```

Значение `defer` работает только в неинтерактивном режиме `-p`. Процесс завершается с кодом `stop_reason: "tool_deferred"`, и вызывающий скрипт может возобновить его позже. `defer` не поддерживается, если Claude выполняет несколько параллельных вызовов одновременно.

### PreModelSwitch

Exit code 2 или корневое поле `decision: "block"` отменяет смену модели. Для более тонкого контроля используйте `hookSpecificOutput.permissionDecision` со значениями `allow`, `deny` или `ask` (параметры `defer`, `updatedInput` и `additionalContext` здесь не поддерживаются).

### TaskCreated

Exit code 2 или `decision: "block"` отменяет создание задачи. Флаг `continue: false` игнорируется.

### PermissionRequest

Хук, завершившийся с exit 2 без объекта `decision`, оставляет стандартный запрос прав нетронутым. Только объект `decision` может одобрить или отклонить вызов. Хуки типа `agent` для этого события пропускаются. В сессиях без пользовательского интерфейса (например, фоновые агенты в режиме `-p`) эти хуки продолжают выполняться, и если ни один хук не принял решение, вызов блокируется.

```json
{
  "hookSpecificOutput": {
    "hookEventName": "PermissionRequest",
    "decision": {
      "behavior": "allow | deny",
      "updatedInput": {},
      "updatedPermissions": [],
      "message": "Причина отклонения вызова",
      "interrupt": false
    }
  }
}
```

### PermissionDenied

Exit code и stderr игнорируются. Для сигнала на повтор:

```json
{
  "hookSpecificOutput": {
    "hookEventName": "PermissionDenied",
    "retry": true
  }
}
```

### PostToolUse

```json
{
  "hookSpecificOutput": {
    "hookEventName": "PostToolUse",
    "additionalContext": "Контекст, внедряемый в диалог рядом с выводом инструмента",
    "updatedToolOutput": { "stdout": "...", "stderr": "", "interrupted": false, "isImage": false }
  }
}
```

Параметр `updatedToolOutput` изменяет то, что видит модель Claude, но не меняет факт уже выполненного действия на диске. Структура должна в точности повторять схему инструмента; для встроенных инструментов при несовпадении схемы используется оригинальный вывод.

### WorktreeCreate

Командные хуки печатают абсолютный путь к созданному ворктри в stdout. HTTP-хуки возвращают JSON:

```json
{ "hookSpecificOutput": { "hookEventName": "WorktreeCreate", "worktreePath": "/abs/path" } }
```

Любой сбой или отсутствие пути приводит к ошибке создания worktree.

### MessageDisplay

```json
{
  "hookSpecificOutput": {
    "hookEventName": "MessageDisplay",
    "displayContent": "Текст для замены на экране терминала"
  }
}
```

Меняет только текст, отображаемый на экране. В контексте модели Claude и в файле транскрипта сохраняется оригинал.

### SessionStart (дополнительные поля)

```json
{
  "hookSpecificOutput": {
    "hookEventName": "SessionStart",
    "additionalContext": "Контекст, добавляемый перед первым промптом",
    "sessionTitle": "имя-ветки-или-фичи",
    "watchPaths": ["/absolute/path/to/watch"],
    "reloadSkills": true,
    "initialUserMessage": "Первый ход в режиме -p"
  }
}
```

Флаг `reloadSkills: true` повторно сканирует папки навыков после завершения хуков, благодаря чему новые навыки, установленные хуком, становятся доступны мгновенно в той же сессии.

### Elicitation

```json
{
  "hookSpecificOutput": {
    "hookEventName": "Elicitation",
    "action": "accept | decline | cancel",
    "content": { "field_name": "значение" }
  }
}
```

### ElicitationResult

Формат аналогичен Elicitation. Переопределяет данные, отправленные пользователем.

### Универсальные поля (для всех событий)

```json
{
  "continue": false,
  "stopReason": "Сообщение для пользователя (не для Claude)",
  "suppressOutput": true,
  "systemMessage": "Предупреждение, отображаемое пользователю",
  "terminalSequence": "\033]777;notify;Заголовок;Текст\007"
}
```

Флаг `"continue": false` полностью останавливает Claude и имеет приоритет над всеми остальными полями решений.

Параметр `terminalSequence` отправляет десктопные уведомления и меняет заголовки окон через escape-последовательности OSC. Разрешены только OSC `0/1/2/9/99/777` и символ BEL. Прямая запись в `/dev/tty` больше не работает начиная с v2.1.139, так как хуки выполняются без управляющего терминала.

---

## Входные данные хуков по типам событий (Input fields)

Все события передают в stdin: `session_id`, `transcript_path`, `cwd`, `hook_event_name` и обычно `permission_mode`. Хуки субагентов также содержат `agent_id` и `agent_type`.

| Событие | Специфические поля входных данных |
|---------|-----------------------------------|
| `SessionStart` | `source`, `model`, опционально `agent_type`, `session_title` |
| `Setup` | `trigger` (`"init"` или `"maintenance"`) |
| `UserPromptSubmit` | `prompt` |
| `UserPromptExpansion` | `expansion_type`, `command_name`, `command_args`, `command_source`, `prompt` |
| `PreToolUse` | `tool_name`, `tool_input`, `tool_use_id` |
| `PermissionRequest` | `tool_name`, `tool_input`, `permission_suggestions` |
| `PermissionDenied` | `tool_name`, `tool_input`, `tool_use_id`, `reason` |
| `PostToolUse` | `tool_name`, `tool_input`, `tool_response`, `tool_use_id`, `duration_ms` |
| `PostToolUseFailure` | `tool_name`, `tool_input`, `tool_use_id`, `error`, `is_interrupt`, `duration_ms` |
| `PostToolBatch` | `tool_calls` (массив с `tool_name`, `tool_input`, `tool_use_id`, `tool_response`) |
| `Notification` | `message`, `title`, `notification_type` |
| `MessageDisplay` | `turn_id`, `message_id`, `index`, `final`, `delta` |
| `SubagentStart` | `agent_id`, `agent_type` |
| `SubagentStop` | `stop_hook_active`, `agent_id`, `agent_type`, `agent_transcript_path`, `last_assistant_message` |
| `TaskCreated` | `task_id`, `task_subject`, `task_description`, `teammate_name`, `team_name` |
| `TaskCompleted` | `task_id`, `task_subject`, `task_description`, `teammate_name`, `team_name` |
| `Stop` | `stop_hook_active`, `last_assistant_message`, `background_tasks`, `session_crons` |
| `StopFailure` | `error`, `error_details`, `last_assistant_message` |
| `TeammateIdle` | `teammate_name`, `team_name` |
| `InstructionsLoaded` | `file_path`, `memory_type`, `load_reason`, `globs`, `trigger_file_path`, `parent_file_path` |
| `ConfigChange` | `source`, `file_path` |
| `CwdChanged` | `old_cwd`, `new_cwd` |
| `DirectoryAdded` | `directory`, `source` |
| `FileChanged` | `file_path`, `event` (`"change"`, `"add"`, `"unlink"`) |
| `WorktreeCreate` | `name` (идентификатор для нового ворктри) |
| `WorktreeRemove` | `worktree_path` |
| `PreCompact` | `trigger`, `custom_instructions` |
| `PostCompact` | `trigger`, `compact_summary` |
| `PreModelSwitch` | `from_model`, `to_model`, `requested_model`, `source`, `context_tokens`, `prompt_cache_warm`, `cache_ttl`, `estimated_cache_write_usd`, `pricing` |
| `PostModelSwitch` | Аналогично `PreModelSwitch`; поле `source` также включает `auto` и `resume` |
| `Elicitation` | `mcp_server_name`, `message`, `mode`, `url`, `elicitation_id`, `requested_schema` |
| `ElicitationResult` | `mcp_server_name`, `action`, `mode`, `elicitation_id`, `content` |
| `SessionEnd` | `reason` |

---

## Конфигурация обработчиков хуков (Handler fields)

### Общие поля для всех типов

| Поле | Описание |
|------|----------|
| `type` | `command`, `http`, `mcp_tool`, `prompt` или `agent` |
| `if` | Синтаксис правил разрешений для фильтрации обработчика. Только для инструментальных событий (`PreToolUse`, `PostToolUse`, `PostToolUseFailure`, `PermissionRequest`, `PermissionDenied`). На других событиях хук с заданным `if` никогда не выполнится |
| `timeout` | Количество секунд до принудительной остановки. Не применяется к фоновым хукам с `async: true`, но действует при `asyncRewake` |
| `statusMessage` | Пользовательский текст спиннера во время выполнения хука |
| `once` | Выполнить один раз за сессию и удалить. Действует только во frontmatter навыка, игнорируется в файлах настроек |

### Поля командного хука (command)

| Поле | Описание |
|------|----------|
| `command` | Команда оболочки или путь к исполняемому файлу |
| `args` | Вектор аргументов: активирует форму прямого запуска exec (без промежуточного shell) |
| `async` | `true` для запуска в фоновом режиме без блокировки основного потока |
| `asyncRewake` | Как `async: true`, но при завершении с кодом 2 пробуждает сессию Claude, выводя stderr (или stdout, если stderr пуст) в качестве системного напоминания |
| `shell` | `"bash"` (по умолчанию) или `"powershell"` (на Windows) |

**Форма shell** (поле `args` не указано): `command` передается в `sh -c`. Поддерживает пайпы, цепочки `&&`, глобы.
**Форма exec** (поле `args` указано): `command` — это путь к бинарнику, каждый элемент массива `args` передается как отдельный неизменяемый аргумент. Рекомендуется для путей с пробелами или переменной `${CLAUDE_PROJECT_DIR}`.

### Поля HTTP-хука (http)

| Поле | Описание |
|------|----------|
| `url` | URL эндпоинта для отправки POST-запроса |
| `headers` | Дополнительные HTTP-заголовки (поддерживают подстановку `$VAR`) |
| `allowedEnvVars` | Список переменных окружения, разрешенных для подстановки в заголовках |

Коды ответа кроме 2xx считаются неблокирующими. Для блокировки сервер должен вернуть 2xx с телом `{ "decision": "block" }` в JSON.

### Поля MCP-инструмента (mcp_tool)

| Поле | Описание |
|------|----------|
| `server` | Имя подключенного MCP-сервера |
| `tool` | Имя инструмента на данном сервере |
| `input` | Аргументы инструмента. Строковые значения поддерживают подстановку `${path}` из входных данных хука |

Сервер должен быть предварительно подключен. События `SessionStart` и `Setup` обычно срабатывают до того, как MCP-серверы успевают инициализироваться.

### Поля промпт-хука (prompt)

| Поле | Описание |
|------|----------|
| `prompt` | Текст промпта для оценки. Используйте переменную `$ARGUMENTS` для подстановки JSON входных данных хука |
| `model` | Переопределение модели (по умолчанию быстрая модель, обычно Haiku) |
| `continueOnBlock` | При значении `ok: false` передает причину обратно модели Claude и продолжает работу вместо остановки |

Возвращает `{ "ok": true/false, "reason": "..." }`.

### Поля агентного хука (agent)

| Поле | Описание |
|------|----------|
| `prompt` | Описание задачи для субагента. Используйте `$ARGUMENTS` для передачи входных данных хука |
| `model` | Переопределение модели субагента |

Запускает субагента с доступом к Read, Grep, Glob (до 50 ходов), который возвращает схему `{ "ok": true/false }`. Экспериментальная возможность.

### Поддержка типов обработчиков по событиям

| Группа событий | Поддерживаемые типы |
|----------------|---------------------|
| `PermissionDenied`, `PostToolBatch`, `PostToolUse`, `PostToolUseFailure`, `PreToolUse`, `Stop`, `SubagentStop`, `TaskCompleted`, `TaskCreated`, `TeammateIdle`, `UserPromptExpansion`, `UserPromptSubmit` | `command`, `http`, `mcp_tool`, `prompt`, `agent` |
| `PermissionRequest` | `command`, `http`, `mcp_tool`, `prompt` (хуки типа `agent` пропускаются) |
| `ConfigChange`, `CwdChanged`, `DirectoryAdded`, `Elicitation`, `ElicitationResult`, `FileChanged`, `InstructionsLoaded`, `MessageDisplay`, `Notification`, `PostCompact`, `PostModelSwitch`, `PreCompact`, `PreModelSwitch`, `SessionEnd`, `StopFailure`, `SubagentStart`, `WorktreeCreate`, `WorktreeRemove` | `command`, `http`, `mcp_tool` |
| `SessionStart`, `Setup` | `command`, `mcp_tool` |

На событии `PermissionDenied` промпт- и агент-хуки выполняются, но их вывод отбрасывается.

---

## Переменные путей (Path placeholders)

| Переменная | Значение |
|------------|----------|
| `${CLAUDE_PROJECT_DIR}` | Корневая директория текущего проекта |
| `${CLAUDE_PLUGIN_ROOT}` | Директория установки плагина (изменяется при обновлении) |
| `${CLAUDE_PLUGIN_DATA}` | Директория постоянных данных плагина (сохраняется при обновлениях) |

Для хуков, использующих эти переменные, предпочтительнее форма exec: каждый элемент `args` передается буквально, исключая проблемы с пробелами и экранированием.

---

## CLAUDE_ENV_FILE

Доступно в хуках `SessionStart`, `Setup`, `CwdChanged` и `FileChanged`. Записывайте строки вида `export VAR=value` в этот файл, чтобы экспортировать переменные в последующие команды Bash в рамках текущей сессии:

```bash
if [ -n "$CLAUDE_ENV_FILE" ]; then
  echo 'export NODE_ENV=production' >> "$CLAUDE_ENV_FILE"
fi
```

Всегда используйте оператор добавления (`>>`), чтобы не перезаписать переменные, установленные другими хуками.

---

## Частые ошибки и тонкости (Common gotchas)

**Лимит продолжений Stop hook**: и `decision: "block"`, и `additionalContext` учитываются в `stop_hook_active` и ограничены лимитом 8 последовательных перезапусков. Считывайте `stop_hook_active` из stdin и завершайте скрипт с кодом 0 при значении `true`, чтобы позволить Claude завершить ответ.

**Exit 1 не блокирует**: без валидного JSON-вывода только код 2 блокирует вызовы `PreToolUse` или `UserPromptSubmit`. Код возврата 1 считается неблокирующей ошибкой, и операция выполняется. Хук также может заблокировать действие с кодом 0, если вернет JSON с решением `permissionDecision: "deny"`. Если путь к скрипту указан с ошибкой, шелл вернет код 127, что также не заблокирует вызов — будьте внимательны при настройке политик безопасности!

**asyncRewake против async**: `asyncRewake: true` запускает хук в фоне И пробуждает сессию при завершении процесса с кодом 2, даже если Claude бездействует. Идеально подходит для длительных проверок в фоновом режиме, которые должны прервать работу только при обнаружении сбоя.

**Бюджет SessionEnd**: общий бюджет по умолчанию составляет 1.5 с. Установка `timeout: 30` в хуке поднимает лимит до 30 с (максимум 60 с), но хуки без персонального `timeout` остаются с ограничением 1.5 с. Переменная `CLAUDE_CODE_SESSIONEND_HOOKS_TIMEOUT_MS=5000` переопределяет глобальный бюджет и, начиная с v2.1.268, задает таймаут для хуков без персональных настроек.

**Пакетная передача MessageDisplay**: вызывается несколько раз за сообщение (для каждой порции строк) в интерактивном режиме и однократно для полного сообщения в режиме `-p`/Agent SDK. Флаг `final: true` сигнализирует о последней порции; не ориентируйтесь только на непустое поле `delta`.

**WorktreeCreate полностью замещает Git**: хук должен полностью выполнить настройку рабочей копии. Файл `.worktreeinclude` не обрабатывается автоматически. Скопируйте `.env` и локальные конфигурационные файлы вручную внутри хука.

**Поле `if` на не-инструментальных событиях**: добавление `if` в `SessionStart`, `Stop` или другие не-инструментальные события молча предотвращает выполнение хука.

**Конфликты нескольких хуков PreToolUse с updatedInput**: все совпавшие хуки выполняются параллельно. Приоритет решений: `deny > defer > ask > allow`. Однако порядок применения `updatedInput` при нескольких хуках не гарантирован. Избегайте одновременной перезаписи аргументов из разных хуков.

**Отсутствие управляющего терминала**: начиная с v2.1.139 хуки выполняются без `/dev/tty`. Для отправки системных всплывающих окон и управления заголовками окон используйте поле `terminalSequence` в JSON вместо прямого вывода escape-последовательностей.

**Таймаут UserPromptSubmit**: 30 с, а не 600 с. Зависший здесь хук полностью блокирует ввод пользователя. Задавайте явный `timeout`, если вашей проверке требуется больше времени.

**Хуки как паттерны проектирования**: раздел [Паттерны проектирования ИИ](./ai-design-patterns.md#observer) сопоставляет хуки с паттернами Observer, Decorator, Command и Deterministic gate.
