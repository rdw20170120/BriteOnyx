# Logging design

We are imitating
[Syslog](https://en.wikipedia.org/wiki/Syslog)
, to some degree.

Syslog's severity levels are:

0  =  Emergency
1  =  Alert
2  =  Critical
3  =  Error
4  =  Warning
5  =  Notice
6  =  Informational
7  =  Debug

We do not need that many levels.
Syslog does not have a "Trace" level.
We have added it,
but we agree with the general sentiment that
"Trace" should be the lowest severity.

We also agree with the sentiment that
programs should be silent
unless they really have something to say.
We try NOT to clutter the user's terminal.

We do not have real levels 0 or 1.
We do not perceive much value in distinguishing
between "Critical", "Alert", and "Emergency"
in our context here.
Some logging frameworks seem
to use "Fatal" to capture them all.
All of these seem to assert
a particular degree of "badness",
which seems best left
to the designer handling a particular situation.
We DO perceive value in having
a level more severe than "Error".

Likewise,
we DO perceive value in having
a level more "severe" than "Info".
Similarly,
"Notice" seems to assert
a particular degree of "Info"
muddied by whether it is
an increased degree of badness or goodness.

We choose to leave the refinement of degree
to the designer handling each particular situation.
We choose simply to define
a "Bad" level that is more severe than "Error"
and a "Good" level that is more "interesting" than "Info".

So, here are our severity levels (prefix `boLogLevel`):

2 = Bad
3 = Error
4 = Warn
5 = Good (used by Done)
6 = Info (used by Action and Activity)
7 = Debug
8 = Trace

We are using level 0 as "Off".
We are using level 9 as "All" (or full).

0 = Off
9 = All

Our logging implementation is introduced in
[`bootstrap.bash`](./briteonyx/bash/bootstrap.bash)
and finalized in
[`logging.bash`](./framework/bash/lib/logging.bash)
.

The "master switch" for logging is the variable `boLogLevel`.
Set its value to control the severity of what actually gets logged.

We recommend "Info" as the default
for production deployments (`boLogLevelDefault`)
which is assigned as such in
[`logging.bash`](./framework/bash/lib/logging.bash)
.
That numeric value is also assigned in
[`bootstrap.bash`](./briteonyx/bash/bootstrap.bash)
though the variable has not yet been defined.
We recommend "Good" for day-to-day personal use
such as we have applied in
[`customize.bash`](./briteonyx/bash/customize.bash)
.

The logging control variables (prefix `boLogControl`)
will hold the necessary control codes
to "flavor" the logging output.
They are not limited to merely color,
but can also include other terminal attributes
such as bold.
Note that 'boLogControlReset' is reserved for "return to normal".
Providing the actual values is done
during account-specific or project-specific customization.

BriteOnyx honors the
[`NO_COLOR`](https://no-color.org)
convention.
Color is one of its design features,
so BriteOnyx uses color by default though.
Similarly,
BriteOnyx honors a similar
`NO_TIME` convention.
We could find nothing established yet,
but it has become obvious to us
that it is sometimes useful
to turn off (almost) all timestamps
just as it is sometimes useful
to turn off all color.
This is primarily targeted at logging output.
We find that
both color and timestamps
tend to really complicate
testing as they clutter (and vary) execution output.
BriteOnyx honors a `boNO` convention
to disable itself completely,
for similar reasons.
