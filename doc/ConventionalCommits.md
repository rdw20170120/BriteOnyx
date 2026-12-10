# Conventional Commits

I want to follow my own variant of Conventional Commits.

REF: <https://git-scm.com/docs/git-interpret-trailers/2.49.0>
REF: <https://semver.org/spec/v2.0.0.html>
REF: <https://www.conventionalcommits.org/en/v1.0.0/>
REF: <https://www.ietf.org/rfc/rfc2119.txt>

Each commit message should consist of:

- HEADER
- BODY
- FOOTER

Where:

- BODY is textual paragraphs
- DESCRIPTION is a one-line text phrase
- HEADER is a series of: TYPE(SCOPE)!: DESCRIPTION
  with "!" as a shorthand for indicating a BREAKING-CHANGE
- FOOTER is a series of: TOKEN: DESCRIPTION
- SCOPE is a noun describing a section of the codebase:
- TOKEN is one or more words separated by "-" instead of " "
  inspired by the git trailer convention
- TYPE is one of:
  - build = changes to build process (if any)
  - chore = some mundane chore not covered by any other type
  - doc = changes only to documentation
  - feat = introduces a new feature (MINOR in Semantic Versioning)
  - fix = patches a bug (PATCH in Semantic Versioning)
  - perf = improves performance without changing functionality
  - refactor = refactors code without changing functionality
  - style = changes only to style
  - test = changes only to tests

The footer token BREAKING-CHANGE (and/or "!" after a TYPE) is used for changes that
break an API (MAJOR in Semantic Versioning).

NOTE:

- Fixing documentation is a "doc" type, not a "fix" type, UNLESS public facing (API)
- Write DESCRIPTION in present tense, brief but clear
- Use lowercase as much as possible, but use mixed case and uppercase when appropriate
- I prefer to start DESCRIPTION (and special source comments) with an initial capital

SCOPE:

- reference to the use of a specific command such as `bash`, `git`, etc.
- reference to the use of a specific convention such as `XDG`, etc.
- startup = shell startup scripts
- ToDo = `ToDo.md` and/or ONLY special comments in source code
