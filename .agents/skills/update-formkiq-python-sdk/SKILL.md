---
name: update-formkiq-python-sdk
description: Regenerate the FormKiQ Python SDK for a requested FormKiQ API release or the latest JWT specification, synchronize the Python package version, and verify the update for review.
---

# Update the FormKiQ Python SDK

Work from the repository root. Check the working tree and index first. Preserve existing edits and the README's JWT add-document example. Use a temporary copy when generation would overwrite local work.

## Regenerate

- For a specific release, check `info.version` in `../formkiq-core/docs/openapi/openapi-jwt.yaml`. If it differs, obtain the JWT spec from a matching FormKiQ Core revision and verify its version before generation. Never relabel another release's client.
- Run `bash generate.sh /path/to/openapi-jwt.yaml` with that file. For the latest upstream master, run `bash generate.sh`. The script passes the spec version to OpenAPI Generator as `packageVersion`.
- Compare `openapi-generator version` with `.openapi-generator/VERSION` and review any template or dependency changes. Keep generated API, model, documentation, test and manifest changes together. Check for obsolete files before removing anything. Existing tests may retain older generation headers.
- Restore the original README usage example if generation replaced it with an access policy deletion example. Keep the updated version lines and API and model indexes.

## Verify

Confirm that README API and package versions, pyproject.toml, setup.py, formkiq_client.__version__, the user agent and configuration debug report all match the selected version. The generator has its own version.

Run `python -m pytest -q` with the project dependencies. If the virtual environment is broken, use `uv run --no-project --with-requirements requirements.txt --with pytest python -m pytest -q`. Check changed operations and model exports directly because generated API tests can be stubs.

Run `git diff --check` and review `git status --short`, including new files. Leave changes unstaged for review unless requested otherwise. Report versions, significant API changes, tests and any unresolved issues.
