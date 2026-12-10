# Design

I have recently encountered some complications
with shell inheritance
and other nuances.
I am researching the best way forward.

This is a collection
of relevant thoughts
and design choices.

I have been doing most of my recent work
on Apple macOS in Ghostty.
However,
I love Linux
and have often done
all my development and deployment work there.
I am returning to that practice
but I first need
my macOS environment
as a stable foundation
under those efforts.

On macOS,
I intentionally leave ZSH as my default shell.
I only stay in ZSH long enough to invoke Bash.
Having ZSH as `SHLVL=1`
means that my terminal (usually) does not close
when I inevitably encounter a Bash error exit.
When BriteOnyx is robust enough,
I intend to change my default shell to Bash.

I am researching other Bash scripting frameworks/libraries, hoping
to deepen my knowledge,
to broaden my framework's coverage,
and to avoid pitfalls
by learning lessons
from those who have gone before me.

On the other hand,
I have been watching the
[Oils for Unix](https://github.com/oils-for-unix/oils)
project.
I am very hopeful about
replacing Bash
with OSH
and eventually YSH.
I have dabbled with them both
but I first want
to build and maintain BriteOnyx
running on Bash.
When that is stable and feature-complete,
I will reimplement BriteOnyx
in OSH and then YSH.
I intend to keep the Bash implementation for
the vast majority of people
who resist moving past Bash
and for
the situations where constraints may force Bash.

On the gripping hand,
I have encountered the
[Wisp](https://github.com/Hinikaa/wisp)
project
that provides a replacement shell
in which one scripts in Lua!
Wisp itself
is written in C++17
with Lua 5.4 embedded.

I have worked in numerous programming languages over the decades.
I have spent much of the last couple of years
researching my best desired language(s)
for my future projects,
several of which are rather big.
I have recently settled on Lua
as the focus of all my future efforts.
I could see myself also using Rust,
but not likely soon
and possibly not ever.

Meanwhile,
I want to build
even-more-robust
and easy-to-use
error handling
into BriteOnyx.
I see some promising
lessons and ideas
for me
in other people's work.
I intend to shamelessly
borrow and build upon
their work,
all with proper attribution.

BriteOnyx will likely eventually include
both a Bash
and a Wisp
implementation,
with lots of integration between them.
I anticipate using Bash
as my login shell
to bootstrap my sessions,
though I hope to find
that Wisp is (eventually) stable and complete enough
to substitute it as my login shell.

I have realized that I overuse environment exporting.
I am pulling back from this,
to an extreme--for the moment.
I am stripping out all `export`s.
I will then `export`
only what I must.
I intend to build tests
to prove to myself
that an `export` is actually required.

I must be careful about signals, traps, and inheritance.
I will redesign, reimplement, and/or borrow
an error, signal, trap approach.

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

Therefore,
I must ensure that BriteOnyx
leaves the `errexit` and `nounset` options disabled
in the final interactive user's shell session.
However,
`nounset` seems helpful
most of the time,
just not at the actual command line.

It seems that `pipefail` is always helpful.

I see that some others
avoid using `errexit`,
as I have for most of my career.
I am returning to that,
so I am stripping out `errexit` for now.
I am hoping for an approach
that makes invoking `errexit` unnecessary.

I am testing across all four combinations
of (non)interactive and non(login) shell sessions.
I do not anticipate a need
to explicitly support other possibilities
such as restricted shell sessions.

BriteOnyx honors the
[`NO_COLOR`](https://no-color.org)
convention.
Color is one of its design features,
so BriteOnyx will use color by default though.
Similarly, BriteOnyx honors a similar
`NO_TIME` convention.
I could find nothing established yet,
but it has become obvious to me
that it is sometimes useful
to turn off (almost) all timestamps
just as it is sometimes useful
to turn off all color.
This is primarily targeted at logging output.
I find that
both color and timestamps
tend to really complicate
testing as they clutter (and vary) execution output.
BriteOnyx honors a `boNO` convention
to disable itself completely,
for similar reasons.

Among my goals is NOT
to make our Bash scripts
still look like Bash.
Quite the opposite,
my goal is
to make DevOps scripting in Bash
look and feel
reasonably safe and robust.
Since Bash is notorious
for NOT looking and feeling
safe and robust,
my goal is to tame
those manifestations
as reasonably as I can.

Therefore,
one of the major challenges and
one of the major focuses of my efforts
is to research, attempt, select, and implement
a suitable solution
for each of Bash's troublesome "quirks".

One particularly troublesome quirk
is Bash's tendency to lose/mask errors
around capturing
the result of a command substitution.

I want to refactor 'In'
from out of various Bash functions.
I think that I can write an `In` function
that will take the name of a Bash variable
and the name of a Bash function,
then call that Bash function
with the value of that variable.
It would first `requireVariable` and `requireFunction`.
That should allow me to delete the 'In' variants
of numerous functions and eliminate the need to create any more.
I likewise think that I can write an `InPair` function
that will do the same, but for a pair of Bash variables
coupled with Bash functions that take two arguments.
Perhaps `In` and `InPair` could even encapsulate
execution of a Bash function along with
execution of a command, builtin, etc.
Indeed,
it seems that there should really be no difference
between executing functions, commands, builtins, etc.
except perhaps for first requiring their existence.
