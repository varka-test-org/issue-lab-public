# AGENTS.md

Dictate: a macOS menu bar app in Swift. Sources in `Sources/Dictate/`, tests in `Tests/DictateTests/`.

## Issues and pull requests
- Search open and closed issues first. Comment on a matching issue instead of filing a new one.
- Build an issue body from the matching form in `.github/ISSUE_TEMPLATE/`: one `###` section per field.
- Follow each field's `description`. Its `placeholder` is an example: never copy it.
- Set the type, one `P0`–`P3` label and an `area:*` label on every issue: `gh` skips the forms.
- Use only existing labels. Propose a new one first; once approved, add it to `.github/labels.yml`.
- Read the new issue back with `gh issue view` and check its type and labels.
- Add `tracker` to a parent issue before its first sub-issue.
- Work on a branch named `<type>/<issue>-<slug>`, like `fix/123-export-timeout`.
