# Clay Map and human validation of agent work

Reviewed December 16, 2026. **Editorial score 4/5** for selective integration in [Development methodologies](../../guide/core/methodologies.md#clay-map). The score reflects usefulness to readers. Team outcomes remain unmeasured in the sources reviewed here.

## What Marmelab contributes

[François Zaninotto's article](https://marmelab.com/blog/2026/12/14/clay-map-a-software-method-where-agents-draft-and-people-shape.html) describes an experiment at Marmelab. In the [specification](https://github.com/marmelab/clay-map/blob/4d19e9f41c9af28332f50072636fff4bb2cba08b/spec/05-process.md), a product engineer vouches for behavior and a developer vouches for the components that support it. The Product Owner reviews a frozen batch in the following cycle and can reject individual features. A change to a dependency can bring a previously validated zone back to its owner's attention.

The guide already covers [individual comprehension](../../guide/roles/learning-with-ai.md#the-uval-protocol) and [verification capacity](../../guide/core/loop-graph-engineering.md#limit-admission-to-verification-capacity). The addition worth keeping is the connection between those practices. A team can identify whose judgment a later change calls into question and which features still depend on that judgment.

## Evidence and limits

- The [leave application](https://github.com/marmelab/clay-map/blob/4d19e9f41c9af28332f50072636fff4bb2cba08b/spec/03-example.md) is fictional. Its delivery time and acceptance counts cannot establish a productivity gain. The [reviewed tree](https://github.com/marmelab/clay-map/tree/4d19e9f41c9af28332f50072636fff4bb2cba08b) contains the specification and illustrations, with no executable map generator or comparative trial results.
- The [maps](https://github.com/marmelab/clay-map/blob/4d19e9f41c9af28332f50072636fff4bb2cba08b/spec/06-comprehension-map.md#validation-and-drift) flag changes. An unchanged test suite can miss a boundary case. An owner may keep a validation after reviewing a change. The [open questions](https://github.com/marmelab/clay-map/blob/4d19e9f41c9af28332f50072636fff4bb2cba08b/spec/11-open-questions.md) include hidden dependencies, shared files, the reliability of explain-back and delayed acceptance.
- The [forecast](https://github.com/marmelab/clay-map/blob/4d19e9f41c9af28332f50072636fff4bb2cba08b/spec/08-progress-and-forecasting.md) uses separate weights for each map and a count of ready features. Splitting a zone can change the weighted fraction without a new decision. The authors advise against individual targets.

## Editorial decision

Try the two maps on one changing business rule. Keep the team's review and release policy fixed and compare late corrections, blocked work and review effort with similar changes. The guide adds a boundary case supplied by a domain owner before generation. This adaptation leaves the full-cycle draft, direct pushes and delayed acceptance as separate choices to evaluate.
