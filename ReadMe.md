# BriteOnyx

> An open-source shell scripting framework
> supporting robust DevOps workflows and shell customization

We have spent entire careers
building and rebuilding
development and deployment environments
for ourselves and our teams--literally hundreds of them.
We have captured and refined our techniques
into this project repository,
and now we are releasing it into the world.
First so that we can leverage it across our machines and projects
and second with the hope that others might find it useful.

We are fully documenting
the lessons, goals, techniques, and implementation
that makes BriteOnyx into our essential tool
for bootstrapping ALL our
user accounts, development environments, and production deployments.

BriteOnyx is very volatile at the moment
as it is under heavy development.
Nonetheless,
it is already quite usable
and already serves as the foundation
of our user accounts and development efforts.

To use BriteOnyx (for now):

- download the
  [install-source.bash](./briteonyx/bash/install-source.bash)
  script to some local `DIRECTORY`
- read that script, understand it, OR do NOT ever trust it (seriously)
- [pick a TAG](https://github.com/rdw20170120/BriteOnyx/tags)
  probably the latest (though there will never be a `latest` tag)
- IF you trust it, use the script to install the BriteOnyx framework:

```sh
source DIRECTORY/install-source.bash \
    BriteOnyx TAG \
    https://github.com/rdw20170120/BriteOnyx.git
```

That will let you review the framework, somewhat, for now.
The next steps are to be able to experiment with the framework
within its own project repository
and eventually from
within YOUR own project repository.
We still have some work to do for that
since we have redesigned the startup process.

We have been using BriteOnyx from
[our Bash profile](https://codeberg.org/rdw6688/dotfile/src/branch/main/.bashrc),
and we have begun to rehook the framework
based on our redesign efforts.
You can see this for yourself in
[our dotfiles project](https://codeberg.org/rdw6688/dotfile).

We still need to hook the redesigned framework into our
[`source_me.bash`](./source_me.bash)
scripts across all my project repositories.
That should happen over the next few weeks.
Since this is the project repository for BriteOnyx itself,
it is a special case.
