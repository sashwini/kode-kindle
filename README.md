# Kode Kindle

Kode Kindle aims to recover legacy Python behaviours as traceable user stories and tests, then use those records to assess new requirements.

This is a project scaffold. The product workflows in [Release 1 requirements](docs/requirements.md) are pending implementation. Only use synthetic or non-confidential repositories.

## Package layout

Under `src/kode_kindle/`, each package has a planned responsibility.

| Package | Responsibility |
| --- | --- |
| `analysis` | Discover Python modules and functions and extract behaviours |
| `generation` | Generate stories, tests and proposed code changes |
| `validation` | Run tests, check mutations and identify coverage gaps |
| `storage` | Persist behaviours, source links, tests and generation logs |
| `agent` | Coordinate requirement analysis and changes through MCP |
| `review` | Report deviations, surface suspicious behaviour and track approvals |

## Development

From the repository root, run the scaffold checks with Python 3 (verified with 3.13.2).

```sh
PYTHONPATH=src python3 -m unittest discover -s tests -v
```

The checks use the standard library. The synthetic example in `tests/fixtures/` illustrates the acceptance scenario in the requirements. There is no application entry point yet.
