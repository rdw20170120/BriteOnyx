# Design

This is a collection
of design choices
and relevant thoughts.

We have been doing most of our recent work
on Apple macOS in Ghostty.
However,
we love Linux and have often done
all our development and deployment work there.
We are returning to that practice but we first need
our macOS environment
as a stable foundation under those efforts.

TODO: Rewrite
On macOS,
we intentionally leave ZSH as our default (login) shell.
We only stay in ZSH long enough to invoke Bash.
Having ZSH as `SHLVL=1`
means that our terminal does not close
when we inevitably encounter a Bash error exit
that does close that Bash session.
When BriteOnyx is robust enough,
we intend to change our default shell to Bash.

We are researching
other Bash scripting frameworks/libraries, hoping
to deepen our knowledge,
to broaden our framework's coverage,
and to avoid pitfalls
by learning lessons from those who have gone before us.

On the other hand,
we have been dabbling with the
[Oils for Unix](https://github.com/oils-for-unix/oils)
project.
We are very hopeful about replacing Bash
with OSH and eventually YSH.
We have played with them both
but we first want
to build and maintain BriteOnyx
running on Bash.
When that is stable and feature-complete,
We intend to reimplement BriteOnyx
in OSH and then YSH.
We intend to keep the Bash implementation for
the vast majority of people who resist moving past Bash
and for the situations where constraints may force Bash.

On the gripping hand,
we have recently encountered the
[Wisp](https://github.com/Hinikaa/wisp)
project that provides a replacement shell
in which one scripts in Lua!
Wisp itself is written in C++17 with Lua 5.4 embedded.

We have worked in numerous programming languages over the decades.
We have spent much of the last couple of years
researching our best desired language(s)
for our future projects
(several of which are rather big).
We have recently settled on Lua
as the focus of all our future efforts.
We could see ourself also using Rust,
but not likely soon
and possibly not ever.

Meanwhile,
we want to build
even-more-robust and easy-to-use error handling
into BriteOnyx.
We see some promising lessons and ideas in other people's work.
We intend to shamelessly borrow and build upon their work,
all with proper attribution.

BriteOnyx will likely eventually include both a Bash and a
[Wisp](https://github.com/Hinikaa/wisp)
implementation,
with lots of integration between them.
We anticipate using Bash as our login shell to bootstrap our sessions,
though we hope to find
that Wisp is (eventually) stable and complete enough
to substitute it as our login and/or interactive shell.
It also seems likely that we will include an
[Oils for Unix](https://github.com/oils-for-unix/oils)
implementation (perhaps both OSH and YSH)
that can be substituted for the Bash implementation.
So BriteOnyx might eventually present users
a unified scripting interface
with the choice of either
Bash, OSH, YSH, or Wisp
as their login shell--with Wisp
perhaps running as their preferred interactive shell.
We must be careful about signals, traps, and inheritance.
We likely will borrow, redesign, and/or reimplement
an error/signal/trap approach.

Shell options are challenging.
Most important is leaving the user
with a "habitable" shell.
Scripts that execute as commands
have their own process,
so they can be much stricter
about their environment
and how they exit it.
Shell startup configuration scripts
must be invoked via `source`
and therefore can directly affect
the user's interactive shell.

We have opted to design around
using `errexit` and `nounset`
during all script execution.
We disable them upon returning control
to the interactive user.
It seems that `pipefail` is always helpful.

We are testing across all four combinations
of (non)interactive and non(login) shell sessions.
We do not anticipate a need
to explicitly support other possibilities
such as restricted shell sessions.

Among our goals is NOT to make our Bash scripts still look like Bash.
Quite the opposite,
our goal is to make DevOps scripting (in Bash, etc.)
look and feel reasonably safe and robust.
Since Bash is notorious for
NOT looking and feeling reasonably safe and robust,
our goal is to tame those manifestations as reasonably as we can.

Therefore,
one of the major challenges and
one of the major focuses of our efforts
is to research, attempt, select, and implement
a suitable solution for each of Bash's troublesome "quirks".

One particularly troublesome quirk is Bash's tendency to lose/mask errors
around capturing the result of a command substitution.

We want to refactor
grabbing values from variables
out of our various Bash functions.
We think that we can write a `From` function
that will take the name of a Bash variable
and the name of a Bash function,
then call that Bash function
with the value of that variable.
It would first `requireVariable` and `requireFunction`.
That should allow us to delete
the 'In' variants of numerous functions
and eliminate the need to create any more.
We likewise think that we can write
a `FromPair` function
that will do the same,
but for a pair of Bash variables
coupled with
Bash functions that take two arguments.
Perhaps `From` and `FromPair` could even encapsulate execution
of a Bash function
along with execution
of a command, builtin, etc.
We think we could even collapse the functionality
of `FromPair` into just `From`.
Indeed,
it seems that there should really be no difference
between executing functions, commands, builtins, etc.
except perhaps for first requiring their existence.
