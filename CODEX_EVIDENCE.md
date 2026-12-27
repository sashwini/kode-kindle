# Kode Kindle — Codex Evidence Pack

**1-Month Build Challenge · 26–27 December 2026 · Setup milestone**

The Codex CLI session metadata records the model and effort below for every observed turn. The fit assessments are retrospective. The session does not record a separate human selection rationale for each task.

## Development log

| SDLC stage | Prompt summary | Model | Effort and task fit | Artifact and commit |
| --- | --- | --- | --- | --- |
| Planning | Check for existing instructions and draft a contributor guide. | `gpt-6.3-astra` | Low · bounded writing task with a supplied outline | [AGENTS.md](AGENTS.md) · [bc8fcaa][base] |
| Requirements | Turn the supplied product scope into testable Release 1 requirements. | `gpt-6.3-astra` | Low · organise explicit constraints and acceptance examples | [Requirements](docs/requirements.md) · [bc8fcaa][base] |
| Design and scaffolding | Separate analysis, generation, validation, storage, agent and review responsibilities. | `gpt-6.3-astra` | Low · create Python package skeletons and metadata | [Packages](src/kode_kindle/) and [packaging](pyproject.toml) · [bc8fcaa][base] |
| Smoke testing | Verify package imports and the shipping threshold. | `gpt-6.3-astra` | Low · direct assertions on a small fixture | [Scaffold tests](tests/test_scaffold.py) · [bc8fcaa][base] |
| Test design | Create a synthetic legacy Python application and independent reference checks. | `gpt-6.3-astra` | Low · small deterministic rules, checked with targeted mutations | [Legacy Shop 3cdd864][shop] · [reference tests](tests/test_legacy_shop.py) pending Kode Kindle commit |
| Verification | Check the independent repository and capture repeatable run evidence. | `gpt-6.3-astra` | Low · compare files and run standard tools | [Script](evidence/check.sh) and [terminal output](evidence/checks.txt) pending commit · inputs [bc8fcaa][base] and [3cdd864][shop] |

## Human review and iteration

- The contributor specified Python and synthetic or non-confidential inputs for Release 1. Codex recorded these limits in S-01 and S-02. The original contributor guide remains unchanged.
- The contributor questioned whether the fixture was nested and requested a separate repository. Codex prepared a standalone baseline. The contributor completed GitHub setup. Reference tests stay outside the scan target to avoid revealing expected results.
- Two manual mutations in an isolated copy exposed test sensitivity. Making shipping free at exactly 50 failed `test_fee_at_threshold`. Removing the stock deduction failed three tests. A failed order can still reduce inventory without recording a sale. This behaviour remains flagged for human review.

## Execution evidence

On Python 3.13.2, the [recorded run](evidence/checks.txt) compiled the committed source, imported it from a ZIP archive and passed **3/3 scaffold tests**. The working tree passed **11/11 tests** including eight reference checks. The fixture matched the separate Legacy Shop checkout.

From the project root with Legacy Shop checked out at [3cdd864][shop] in `../legacy-shop`, run:

```sh
sh evidence/check.sh
```

The wheel build was blocked because pip could not reach the package index to fetch `setuptools>=68`. The scaffold has no application entry point yet. End-to-end behaviour recovery and CI remain unverified.

[base]: https://github.com/sashwini/kode-kindle/commit/bc8fcaa1fe9f1e15b6435e4e78695b194d9a7dc7
[shop]: https://github.com/sashwini/legacy-shop/commit/3cdd864980779dbbdc32a9aba7c776bece6991c6
