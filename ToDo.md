# ToDo items for this project

These are outstanding items of work for us to do.
This list is intended to be kept short and simple enough
that it can be visually scanned and managed.

Items should be checked-off when completed and sorted to the bottom.
Items should be ~~struck-out~~ to indicate that they have been canceled,
unless they should merely be deleted.

Item order is designed so that sorting the items puts the next workable item first.
Order is no longer relevant once the item is completed, so remove it.

Order is a single character:

- digit = order priority where 1=soonest thru 9=latest
- `0` = template line
- `?` = order is still unknown
- `A` = use Bash as primary shell
- `L` = use Lua as primary language
- `P` = item is paused (in-progress or started but not finished)
- `Z` = backlog

Use other characters for other meanings and purposes, but document them here first.
These work item descriptions should be first candidates for their `git` commit messages,
following my Conventional Commits.

1. [ ] 0 TYPE(SCOPE): DESCRIPTION
1. [ ] 1 feat(bash): Implement strategy for customization/extension scripts
1. [ ] 9 feat(bash): Ensure consistent use of `absolute`
1. [ ] 9 feat(bash): Ensure consistent use of `baseOf`
1. [ ] 9 feat(bash): Ensure consistent use of `dirOf`
1. [ ] 9 feat(bash): Ensure consistent use of `executing`
1. [ ] 9 feat(bash): Ensure consistent use of `logArgument`
1. [ ] 9 feat(bash): Ensure consistent use of `parentOf`
1. [ ] 9 feat(bash): Ensure consistent use of `requireArguments`
1. [ ] 9 feat(bash): Prefer `printf` over `echo`
1. [ ] ? chore(bash): For each variant of Bash syntax, chose a preference
1. [ ] ? feat(bash): Adapt project scripts to be wrappers for project functions
1. [ ] ? feat(bash): Retain stable functions for executable scripts
1. [ ] ? fix(bash): Prefer variable assignment over capturing command substitution
1. [ ] A feat(bash): Create `alias`es for special comments
1. [ ] A feat(bash): Enhance command-line argument handling
1. [ ] A feat(bash): Enhance tracing to skip stable functions
1. [ ] P feat(bash): Minimize BriteOnyx's mandatory footprint
1. [ ] Z feat(bash): Check for unwanted naming or syntax
1. [ ] Z feat(bash): Check for unwanted special comment keywords
1. [ ] Z feat(bash): Check for uppercase letter right after special comment keyword
1. [ ] Z feat(bash): For each variant of Bash syntax, chose a preference
1. [ ] Z feat(bash): Implement 'check' functions
1. [ ] Z feat(bash): Implement 'is' functions
1. [ ] Z feat(bash): Implement 'report' functions
1. [ ] Z feat(bash): Implement `array` module
1. [ ] Z feat(bash): Implement `string` module
1. [ ] Z feat(bash): Implement `time` module
1. [ ] Z feat(bash): Implement support for scripts to properly use `trap` to cleanup
1. [ ] Z feat(bash): Show invocables (alias, builtin, command, function, script)
1. [ ] Z feat(lua): Rewrite code generation in Lua
1. [ ] Z feat(lua): Try `wisp` as replacement shell
1. [ ] Z refactor(bash): Extract BriteOnyx from other project repositories
1. [ ] Z refactor(bash): Refactor functions into dependency tiers
1. [ ] Z refactor(lua): Refactor functions into dependency tiers
1. [x] chore(bash): Prefer `declare` over `typeset`, outside of functions
1. [x] chore(bash): Prefer `local` inside functions
1. [x] chore(bash): Remove extraneous use of `builtin`
1. [x] chore(bash): Remove extraneous use of `command`
1. [x] chore(bash): Rename `prepareToSourceOptional`
1. [x] doc(git): Recapture my Conventional Commits
1. [x] feat(bash): Adapt scripts to behave well when `boNO` disables BriteOnyx
1. [x] feat(bash): Honor [`NO_COLOR`](https://no-color.org)
1. [x] feat(bash): Implement `NO_TIME` to disable nonessential timestamps in output
1. [x] feat(bash): Implement `boNO` to disable BriteOnyx
1. [x] feat(git): Reimplement `git` commit template
1. [x] refactor(bash): Rename module scripts to `MODULE.bash`
