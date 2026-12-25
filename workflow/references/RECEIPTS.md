# cflow Completion Receipts

Receipts are an optional private log for spotting trends: which reviews send work
back, what gets redone, and what wastes time. They aren't acceptance or evidence.
When the store is disabled or unset, write nothing and say nothing.

When `KERNEL.md`'s trigger applies, append one JSON line to
`<store>/<YYYY-MM>.jsonl`. Use what you already know; never rerun or look
anything up to fill it. Never edit an earlier line.

| Field | Content |
| --- | --- |
| `date`, `repo`, `item` | UTC date, `owner/name`, stable work item ID |
| `pr` | PR number, when there is one; otherwise `where`, a pointer to the result |
| `shape`, `state` | `implementation`, `explore`, `spike` or `prototype`; `done`, `partial`, `blocked` or `dropped` |
| `author` | Model and effort as launched, or `unknown` |
| `reviews` | One entry per stage: `stage`, `by` (model and effort), `first` (`pass` or `back`), `worst` (worst finding in a few words, or `none`). A sweep is one entry |
| `redone` | What was rebuilt or thrown away and why, or `none` |
| `snags` | What got in the way: a tool, setup or rule, even if it cost little. The error in a few words, and how long, if it cost real time. Or `none` |

When something later proves a line wrong (a defect, a revert, work dropped or an
operator correction), append a short line with the same `item` and `later`.

Take your workers' snags from their reports. Older lines say `lost` instead of `snags`; they
stay valid.

Leave out secrets, personal paths, transcripts and customer data. Older folders of one
file per receipt stay as they are.
