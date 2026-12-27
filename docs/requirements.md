# Kode Kindle — Release 1 requirements

Kode Kindle must distinguish observed behaviour from intended behaviour. A passing test records what the code does today. Human review determines whether that behaviour is desirable.

## Scope

- **S-01** Support Python source repositories only in Release 1.
- **S-02** Process only synthetic or non-confidential codebases. Establish eligibility before sending any source to a model.

## Recover current behaviour

| ID | Requirement |
| --- | --- |
| REC-01 | Scan a repository and inventory its Python modules and functions. Extract each distinct observable behaviour, including boundary cases, side effects and exceptions where present. |
| REC-02 | Generate a user story and a set of executable characterisation tests for each behaviour. Preserve unexpected outcomes in the baseline. |
| REC-03 | Store each behaviour with its story and tests. Link every story and test to the originating source revision, file, module and function or module-level location. |
| REC-04 | Run the tests on the original source. For each behaviour, introduce a targeted change in an isolated copy and verify that a corresponding test fails because of that change. Restore the original baseline after validation. |
| REC-05 | Flag uncovered source, missing tests, baseline failures, surviving mutations and inconclusive checks for human review. Claim validation only when the baseline passes and the relevant mutation is detected. |
| REC-06 | Flag suspicious behaviour, including likely bugs preserved by passing tests. Show reviewers the observed result, source and supporting tests. |

## Handle a new requirement

1. **CHG-01** The Model Context Protocol (MCP) agent must compare each incoming requirement against stored behaviours and tests and identify affected source and documentation.
2. **CHG-02** Amend the affected documentation and generate a proposed code change. Preserve the original tests for comparison so updates cannot silently erase evidence of changed behaviour.
3. **CHG-03** Run the full test suite against the proposal. Report every deviation, including intended changes. Each report must name the requirement, affected function, failing test and confidence level. Include expected and actual outcomes.
4. **CHG-04** Hold generated code and documentation for explicit human approval before merge.

## Auditability

**AUD-01** Log every generation run, including failed attempts. Record the run identifier, model, reasoning effort and links to the relevant inputs and generated outputs.

## Acceptance example

Use the synthetic [shipping fixture](../tests/fixtures/shipping.py).

- Recover that an order of exactly 50 incurs a fee of 5, while 51 ships free. Link the story and boundary tests to `shipping_fee`.
- Change `>` to `>=` in an isolated copy. The test for 50 must fail. If it passes, report the coverage gap.
- Given requirement **R-001**, “Ship orders of 50 or more for free,” propose the boundary change and amend the story.
- Report R-001, `shipping_fee`, `test_fee_at_threshold`, expected 5, actual 0 and a confidence level. Keep the proposal pending approval and verify the generation log.

## Open decisions

Define the eligibility check, confidence scale and reviewer approval mechanism before implementing those workflows.
