# HowTo do stuff

This document captures how to do various "stuff"
that I eventually want to move somewhere else.
For most "stuff",
I want to automate it in one or more scripts.
For some stuff,
I want to create an appropriate document
focused on that particular kind of "stuff".

## Publish a release

When it is time to publish a new release,
here are my steps.

1. First, finish all the changes
1. Commit those changes
1. `git tag -a X.Y.Z -m "Release X.Y.Z"`
1. `git push origin --follow-tags`

However,
since I want annotated tags to be pushed
by default for all my project repositories,
I have configured Git globally with
`push.followTags=true`.
I want to add this to each project directly, though,
so that they stand alone.

## Search & replace in files

I can search & replace in files by combining several CLI tools.
I can use `rg` to search for files containing a particular string.
I can use `sd` to replace that particular string with another string,
in a particular file.
I can use `xargs` to connect the two tools.
`rg --files-with-matches --fixed-strings 'SEARCH'` will give me a list of files,
one per line,
that contain the SEARCH string.
I can pipe that output into `xargs -I % sd --fixed-strings 'SEARCH' 'REPLACE' %`
so that `sd` will update each file,
replacing the SEARCH string with the REPLACE string.
So the whole command looks like:

```bash
rg --files-with-matches --fixed-strings 'SEARCH' |
    xargs -I % sd --fixed-strings 'SEARCH' 'REPLACE' %
```
