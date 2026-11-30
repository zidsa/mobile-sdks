# Contributing

Thanks for helping. The rules every change follows are in [AGENTS.md](AGENTS.md). This page holds the commands.

To report a bug or ask for a feature, [open an issue](https://github.com/zidsa/mobile-sdks/issues/new/choose).
To report a security problem, follow [SECURITY.md](SECURITY.md) instead.

## Regenerate the clients

```bash
scripts/generate.sh                      # from the live spec
scripts/generate.sh spec/openapi.json    # from the committed spec
python3 scripts/test_normalize_spec.py
```

The script needs Docker. A second run must leave `git status` clean.

## Check a package

Run the `run:` steps of the job for each folder you changed in [`.github/workflows/ci.yml`](.github/workflows/ci.yml).
CI runs every job on every PR. Use the tool versions `ci.yml` pins (Flutter, JDK, Gradle). A newer Flutter adds
deprecation infos that fail `flutter analyze --fatal-infos`.

## Branches and commits

Name a branch `<type>/<name_in_snake_case>`. Write each commit as `<type>: <message>` in lower case, one change per commit.
The types are `feat`, `fix`, `refactor` and `chore`.
