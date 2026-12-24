<a id="dates-and-times"></a>

# Dates and Times

To assist project planning, TODO items can be labeled with a date
and/or a time.  The specially formatted string carrying the date and
time information is called a *timestamp* in Org mode.  This may be
a little confusing because timestamp is often used as indicating when
something was created or last changed.  However, in Org mode this term
is used in a much wider sense.

Timestamps can be used to plan appointments, schedule tasks, set
deadlines, track time, and more.  The following sections describe
the timestamp format and tooling that Org mode provides for common
use cases dealing with time and time intervals.


<a id="timestamps"></a>

## Timestamps

A timestamp is a specification of a date&mdash;possibly with a time or
time range&mdash;in a special format, either `<2003-09-16 Tue>` or
`<2003-09-16 Tue 09:39>` or `<2003-09-16 Tue 12:00-12:30>`<sup><a id="fnr.56" class="footref" href="25-footnotes.md#fn.56" role="doc-backlink">56</a></sup>.
A timestamp can appear anywhere in the headline or body of an Org tree
entry.  Its presence causes entries to be shown on specific dates in
the agenda (see [Weekly/daily agenda](13-agenda-views.md#weekly-daily-agenda)).  We distinguish:

-   **Plain timestamp; Event; Appointment:** A simple timestamp just assigns a date/time to an item.  This is
    just like writing down an appointment or event in a paper agenda.
    In the agenda display, the headline of an entry associated with
    a plain timestamp is shown exactly on that date.  There can be
    multiple timestamps in an item.
    
    ```
    * Meet Peter at the movies
      <2006-11-01 Wed 19:15>
    * Discussion on climate change
      <2006-11-02 Thu 10:00-12:00>
    * My days off
      <2006-11-03 Fri>
      <2006-11-06 Mon>
    ```

-   **Timestamp with repeater interval:** A timestamp may contain a *repeater interval*, indicating that it
    applies not only on the given date, but again and again after
    a certain interval of N hours (h), days (d), weeks (w), months (m),
    or years (y).  The following shows up in the agenda every Wednesday:
    
    ```
    * Pick up Sam at school
      <2007-05-16 Wed 12:30 +1w>
    ```

-   **Diary-style expression entries:** For more complex date specifications, Org mode supports using the
    special expression diary entries implemented in the
    [Emacs Calendar package](https://www.gnu.org/software/emacs/manual/html_node/emacs/Special-Diary-Entries.html)<sup><a id="fnr.57" class="footref" href="25-footnotes.md#fn.57" role="doc-backlink">57</a></sup>.
    For example, with optional time:
    
    ```
    * 22:00-23:00 The nerd meeting on every 2nd Thursday of the month
      <%%(diary-float t 4 2) 22:00-23:00>
    ```

-   **Time range:** Time range is a timestamp having two time units connected by `-`
    
    ```
    * Discussion on climate change
       <2006-11-02 Thu 10:00-12:00>
    ```

-   **Time/Date range:** Two timestamps connected by `--` denote a range.  In the agenda, the
    headline is shown on the first and last day of the range, and on any
    dates that are displayed and fall in the range.  The first example
    specifies just the dates of the range while the second example
    specifies a time range for each date.
    
    ```
    ** Meeting in Amsterdam
       <2004-08-23 Mon>--<2004-08-26 Thu>
    ** This weeks committee meetings
       <2004-08-23 Mon 10:00-11:00>--<2004-08-26 Thu 10:00-11:00>
    ```

-   **Inactive timestamp:** Just like a plain timestamp, but with square brackets instead of
    angular ones.  These timestamps are inactive in the sense that they
    do *not* trigger an entry to show up in the agenda.
    
    ```
    * Gillian comes late for the fifth time
      [2006-11-01 Wed]
    ```


<a id="creating-timestamps"></a>

## Creating Timestamps

For Org mode to recognize timestamps, they need to be in the specific
format.  All commands listed below produce timestamps in the correct
format.

-   **<kbd>SPC m d t</kbd> (`org-timestamp`):** Prompt for a date and insert a corresponding timestamp.  When point
    is at an existing timestamp in the buffer, the command is used to
    modify this timestamp instead of inserting a new one.  When this
    command is used twice in succession, a time range is inserted.
    
    When called with a prefix argument, use the alternative format which
    contains date and time.  The default time can be rounded to
    multiples of 5 minutes.  See the option
    `org-time-stamp-rounding-minutes`.
    
    With two prefix arguments, insert an active timestamp with the
    current time without prompting.

-   **<kbd>SPC m d T</kbd> (`org-timestamp-inactive`):** Like <kbd>SPC m d t</kbd>, but insert an inactive timestamp that does
    not cause an agenda entry.

-   **<kbd>C-c C-c</kbd>:** Normalize timestamp, insert or fix day name if missing or wrong.

-   **<kbd>C-c &lt;</kbd> (`org-date-from-calendar`):** Insert a timestamp corresponding to point date in the calendar.

-   **<kbd>C-c &gt;</kbd> (`org-goto-calendar`):** Access the Emacs calendar for the current date.  If there is
    a timestamp in the current line, go to the corresponding date
    instead.

-   **<kbd>C-c C-o</kbd> (`org-open-at-point`):** Access the agenda for the date given by the timestamp or -range at
    point (see [Weekly/daily agenda](13-agenda-views.md#weekly-daily-agenda)).

-   **<kbd>C-S-h</kbd> (`org-timestamp-down-day`), <kbd>C-S-l</kbd> (`org-timestamp-up-day`):** Change date at point by one day.  These key bindings conflict with
    shift-selection and related modes (see [Packages that conflict with Org mode](19-miscellaneous.md#packages-that-conflict-with-org-mode)).

-   **<kbd>C-S-k</kbd> (`org-timestamp-up`), <kbd>C-S-j</kbd> (`org-timestamp-down`):** On the beginning or enclosing bracket of a timestamp, change its
    type.  Within a timestamp, change the item under point.  Point can
    be on a year, month, day, hour or minute.  When the timestamp
    contains a time range like `15:30-16:30`, modifying the first time
    also shifts the second, shifting the time block with constant
    length.  To change the length, modify the second time.  Note that if
    point is in a headline and not at a timestamp, these same keys
    modify the priority of an item (see [Priorities](07-todo-items.md#priorities)).  The key bindings
    also conflict with shift-selection and related modes (see [Packages that conflict with Org mode](19-miscellaneous.md#packages-that-conflict-with-org-mode)).

-   **<kbd>SPC m c t</kbd> (`org-evaluate-time-range`):** Evaluate a time range by computing the difference between start and
    end.  With a prefix argument, insert result after the time range (in
    a table: into the following column).


<a id="the-date-time-prompt"></a>

### The date/time prompt

When Org mode prompts for a date/time, the default is shown in default
date/time format, and the prompt therefore seems to ask for a specific
format.  But it in fact accepts date/time information in a variety of
formats.  Generally, the information should start at the beginning of
the string.  Org mode finds whatever information is in there and
derives anything you have not specified from the *default date and
time*.  The default is usually the current date and time, but when
modifying an existing timestamp, or when entering the second stamp of
a range, it is taken from the stamp in the buffer.  When filling in
information, Org mode assumes that most of the time you want to enter
a date in the future: if you omit the month/year and the given
day/month is *before* today, it assumes that you mean a future
date<sup><a id="fnr.58" class="footref" href="25-footnotes.md#fn.58" role="doc-backlink">58</a></sup>.  If the date has been automatically shifted into the
future, the time prompt shows this with `(=>F)`.

For example, let&rsquo;s assume that today is **June 13, 2006**.  Here is how
various inputs are interpreted, the items filled in by Org mode are in
**bold**.

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>3-2-5</code></td>
<td class="org-left">&rArr; 2003-02-05</td>
</tr>

<tr>
<td class="org-left"><code>2/5/3</code></td>
<td class="org-left">&rArr; 2003-02-05</td>
</tr>

<tr>
<td class="org-left"><code>14</code></td>
<td class="org-left">&rArr; <b>2006</b>-<b>06</b>-14</td>
</tr>

<tr>
<td class="org-left"><code>12</code></td>
<td class="org-left">&rArr; <b>2006</b>-<b>07</b>-12</td>
</tr>

<tr>
<td class="org-left"><code>2/5</code></td>
<td class="org-left">&rArr; <b>2007</b>-02-05</td>
</tr>

<tr>
<td class="org-left"><code>Fri</code></td>
<td class="org-left">&rArr; nearest Friday (default date or later)</td>
</tr>

<tr>
<td class="org-left"><code>sep 15</code></td>
<td class="org-left">&rArr; <b>2006</b>-09-15</td>
</tr>

<tr>
<td class="org-left"><code>feb 15</code></td>
<td class="org-left">&rArr; <b>2007</b>-02-15</td>
</tr>

<tr>
<td class="org-left"><code>sep 12 9</code></td>
<td class="org-left">&rArr; 2009-09-12</td>
</tr>

<tr>
<td class="org-left"><code>12:45</code></td>
<td class="org-left">&rArr; <b>2006</b>-<b>06</b>-<b>13</b> 12:45</td>
</tr>

<tr>
<td class="org-left"><code>22 sept 0:34</code></td>
<td class="org-left">&rArr; <b>2006</b>-09-22 0:34</td>
</tr>

<tr>
<td class="org-left"><code>w4</code></td>
<td class="org-left">&rArr; ISO week for of the current year <b>2006</b></td>
</tr>

<tr>
<td class="org-left"><code>2012 w4 fri</code></td>
<td class="org-left">&rArr; Friday of ISO week 4 in 2012</td>
</tr>

<tr>
<td class="org-left"><code>2012-w04-5</code></td>
<td class="org-left">&rArr; Same as above</td>
</tr>
</tbody>
</table>

Furthermore, you can specify a relative date by giving, as the *first*
thing in the input: a plus/minus sign, a number and a letter---`h`,
`d`, `w`, `m` or `y`&mdash;to indicate a change in hours, days, weeks,
months, or years.  With `h` the date is relative to the current time,
with the other letters and a single plus or minus, the date is
relative to today at 00:00.  With a double plus or minus, it is
relative to the default date.  If instead of a single letter, you use
the abbreviation of day name, the date is the Nth such day, e.g.:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>+0</code></td>
<td class="org-left">&rArr; today</td>
</tr>

<tr>
<td class="org-left"><code>.</code></td>
<td class="org-left">&rArr; today</td>
</tr>

<tr>
<td class="org-left"><code>+2h</code></td>
<td class="org-left">&rArr; two hours from now</td>
</tr>

<tr>
<td class="org-left"><code>+4d</code></td>
<td class="org-left">&rArr; four days from today</td>
</tr>

<tr>
<td class="org-left"><code>+4</code></td>
<td class="org-left">&rArr; same as +4d</td>
</tr>

<tr>
<td class="org-left"><code>+2w</code></td>
<td class="org-left">&rArr; two weeks from today</td>
</tr>

<tr>
<td class="org-left"><code>++5</code></td>
<td class="org-left">&rArr; five days from default date</td>
</tr>

<tr>
<td class="org-left"><code>+2tue</code></td>
<td class="org-left">&rArr; second Tuesday from now</td>
</tr>
</tbody>
</table>

The function understands English month and weekday abbreviations.  If
you want to use unabbreviated names and/or other languages, configure
the variables `parse-time-months` and `parse-time-weekdays`.

Not all dates can be represented in a given Emacs implementation.  By
default, Org mode forces dates into the compatibility range 1970&ndash;2037
which works on all Emacs implementations.  If you want to use dates
outside this range, read the docstring of the variable
`org-read-date-force-compatible-dates`.

You can specify a time range by giving start and end times or by
giving a start time and a duration (in HH:MM format).  Use one or two
dash(es) as the separator in the former case and use `+` as the
separator in the latter case, e.g.:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>11am-1:15pm</code></td>
<td class="org-left">&rArr; 11:00-13:15</td>
</tr>

<tr>
<td class="org-left"><code>11h-13h15</code></td>
<td class="org-left">&rArr; same as above</td>
</tr>

<tr>
<td class="org-left"><code>11am--1:15pm</code></td>
<td class="org-left">&rArr; same as above</td>
</tr>

<tr>
<td class="org-left"><code>11am+2:15</code></td>
<td class="org-left">&rArr; same as above</td>
</tr>
</tbody>
</table>

Parallel to the minibuffer prompt, a calendar is popped up<sup><a id="fnr.59" class="footref" href="25-footnotes.md#fn.59" role="doc-backlink">59</a></sup>.  When you exit the date
prompt, either by clicking on a date in the calendar, or by pressing
<kbd>RET</kbd>, the date selected in the calendar is combined with the
information entered at the prompt.  You can control the calendar fully
from the minibuffer:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><kbd>RET</kbd></td>
<td class="org-left">Choose date at point in calendar.</td>
</tr>

<tr>
<td class="org-left"><kbd>mouse-1</kbd></td>
<td class="org-left">Select date by clicking on it.</td>
</tr>

<tr>
<td class="org-left"><kbd>C-l</kbd></td>
<td class="org-left">One day forward.</td>
</tr>

<tr>
<td class="org-left"><kbd>C-h</kbd></td>
<td class="org-left">One day backward.</td>
</tr>

<tr>
<td class="org-left"><kbd>C-j</kbd></td>
<td class="org-left">One week forward.</td>
</tr>

<tr>
<td class="org-left"><kbd>C-k</kbd></td>
<td class="org-left">One week backward.</td>
</tr>

<tr>
<td class="org-left"><kbd>C-S-l</kbd></td>
<td class="org-left">One month forward.</td>
</tr>

<tr>
<td class="org-left"><kbd>C-S-h</kbd></td>
<td class="org-left">One month backward.</td>
</tr>

<tr>
<td class="org-left"><kbd>&gt;</kbd></td>
<td class="org-left">Scroll calendar forward by one month.</td>
</tr>

<tr>
<td class="org-left"><kbd>&lt;</kbd></td>
<td class="org-left">Scroll calendar backward by one month.</td>
</tr>

<tr>
<td class="org-left"><kbd>M-v</kbd></td>
<td class="org-left">Scroll calendar forward by 3 months.</td>
</tr>

<tr>
<td class="org-left"><kbd>C-v</kbd></td>
<td class="org-left">Scroll calendar backward by 3 months.</td>
</tr>

<tr>
<td class="org-left"><kbd>C-.</kbd></td>
<td class="org-left">Select today&rsquo;s date<sup><a id="fnr.60" class="footref" href="25-footnotes.md#fn.60" role="doc-backlink">60</a></sup></td>
</tr>
</tbody>
</table>

The actions of the date/time prompt may seem complex, but I assure you
they will grow on you, and you will start getting annoyed by pretty
much any other way of entering a date/time out there.  To help you
understand what is going on, the current interpretation of your input
is displayed live in the minibuffer<sup><a id="fnr.61" class="footref" href="25-footnotes.md#fn.61" role="doc-backlink">61</a></sup>.


<a id="custom-time-format"></a>

### Custom time format

Org mode uses the standard ISO notation for dates and times as it is
defined in ISO 8601.  If you cannot get used to this and require
another representation of date and time to keep you happy, you can get
it by customizing the variables `org-display-custom-times` and
`org-timestamp-custom-formats`.

-   **<kbd>C-c C-x C-t</kbd> (`org-toggle-timestamp-overlays`):** Toggle the display of custom formats for dates and times.

Org mode needs the default format for scanning, so the custom
date/time format does not *replace* the default format.  Instead, it
is put *over* the default format using text properties.  This has the
following consequences:

-   You cannot place point onto a timestamp anymore, only before or
    after.

-   The <kbd>C-S-k</kbd> and <kbd>C-S-j</kbd> keys can no longer be used
    to adjust each component of a timestamp.  If point is at the
    beginning of the stamp, <kbd>C-S-k</kbd> and <kbd>C-S-j</kbd> change
    the stamp by one day, just like <kbd>C-S-h</kbd>
    <kbd>C-S-l</kbd>.  At the end of the stamp, change the time by one
    minute.

-   If the timestamp contains a range of clock times or a repeater,
    these are not overlaid, but remain in the buffer as they were.

-   When you delete a timestamp character-by-character, it only
    disappears from the buffer after *all* (invisible) characters
    belonging to the ISO timestamp have been removed.

-   If the custom timestamp format is longer than the default, and you
    are using dates in tables, table alignment will be messed up.  If
    the custom format is shorter, things do work as expected.


<a id="deadlines-and-scheduling"></a>

## Deadlines and Scheduling

A timestamp may be preceded by special keywords to facilitate
planning.  Both the timestamp and the keyword have to be positioned
immediately after the task they refer to.

-   **`DEADLINE`:** Meaning: the task&mdash;most likely a TODO item, though not
    necessarily&mdash;is supposed to be finished on that date.
    
    On the deadline date, the task is listed in the agenda.  In
    addition, the agenda for *today* carries a warning about the
    approaching or missed deadline, starting `org-deadline-warning-days`
    before the due date, and continuing until the entry is marked as
    done.  An example:
    
    ```
    *** TODO write article about the Earth for the Guide
        DEADLINE: <2004-02-29 Sun>
        The editor in charge is [[bbdb:Ford Prefect]]
    ```
    
    You can specify a different lead time for warnings for a specific
    deadlines using the following syntax.  Here is an example with
    a warning period of 5 days `DEADLINE: <2004-02-29 Sun -5d>`.  This
    warning is deactivated if the task gets scheduled, and you set
    `org-agenda-skip-deadline-prewarning-if-scheduled` to `t`.

-   **`SCHEDULED`:** Meaning: you are planning to start working on that task on the given
    date.
    
    The headline is listed under the given date<sup><a id="fnr.62" class="footref" href="25-footnotes.md#fn.62" role="doc-backlink">62</a></sup>.  In addition,
    a reminder that the scheduled date has passed is present in the
    compilation for *today*, until the entry is marked as done, i.e.,
    the task is automatically forwarded until completed.
    
    ```
    *** TODO Call Trillian for a date on New Years Eve.
        SCHEDULED: <2004-12-25 Sat>
    ```
    
    If you want to *delay* the display of this task in the agenda, use
    `SCHEDULED: <2004-12-25 Sat -2d>`: the task is still scheduled on
    the 25th but will appear two days later.  In case the task contains
    a repeater, the delay is considered to affect all occurrences; if
    you want the delay to only affect the first scheduled occurrence of
    the task, use `--2d` instead.  See `org-scheduled-delay-days` and
    `org-agenda-skip-scheduled-delay-if-deadline` for details on how to
    control this globally or per agenda.
    
    > Scheduling an item in Org mode should *not* be understood in the
    > same way that we understand *scheduling a meeting*.  Setting a date
    > for a meeting is just a simple appointment, you should mark this
    > entry with a simple plain timestamp, to get this item shown on the
    > date where it applies.  This is a frequent misunderstanding by Org
    > users.  In Org mode, *scheduling* means setting a date when you want
    > to start working on an action item.

You may use timestamps with repeaters in scheduling and deadline
entries.  Org mode issues early and late warnings based on the
assumption that the timestamp represents the *nearest instance* of the
repeater.  However, the use of diary expression entries like

    <%%(diary-float t 42)>

in scheduling and deadline timestamps is limited.  Org mode does not
know enough about the internals of each function to issue early and
late warnings.  However, it shows the item on each day when the
expression entry matches.


<a id="inserting-deadlines-or-schedules"></a>

### Inserting deadlines or schedules

The following commands allow you to quickly insert a deadline or to
schedule an item:<sup><a id="fnr.63" class="footref" href="25-footnotes.md#fn.63" role="doc-backlink">63</a></sup>

-   **<kbd>SPC m d d</kbd> (`org-deadline`):** Insert `DEADLINE` keyword along with a stamp.  The insertion happens
    in the line directly following the headline.  Remove any `CLOSED`
    timestamp.  When called with a prefix argument, also remove any
    existing deadline from the entry.  Depending on the variable
    `org-log-redeadline`, take a note when changing an existing
    deadline<sup><a id="fnr.64" class="footref" href="25-footnotes.md#fn.64" role="doc-backlink">64</a></sup>.

-   **<kbd>SPC m d s</kbd> (`org-schedule`):** Insert `SCHEDULED` keyword along with a stamp.  The insertion
    happens in the line directly following the headline.  Remove any
    `CLOSED` timestamp.  When called with a prefix argument, also remove
    the scheduling date from the entry.  Depending on the variable
    `org-log-reschedule`, take a note when changing an existing
    scheduling time<sup><a id="fnr.65" class="footref" href="25-footnotes.md#fn.65" role="doc-backlink">65</a></sup>.

-   **<kbd>SPC m s s d</kbd> (`org-check-deadlines`):** Create a sparse tree with all deadlines that are either past-due, or
    which will become due within `org-deadline-warning-days`.  With
    <kbd>SPC u</kbd> prefix, show all deadlines in the file.  With
    a numeric prefix, check that many days.  For example, <kbd>1 SPC m s s d</kbd> shows all deadlines due tomorrow.

-   **<kbd>SPC m s s b</kbd> (`org-check-before-date`):** Sparse tree for deadlines and scheduled items before a given date.

-   **<kbd>SPC m s s a</kbd> (`org-check-after-date`):** Sparse tree for deadlines and scheduled items after a given date.

Note that `org-schedule` and `org-deadline` supports setting the date
by indicating a relative time e.g., `+1d` sets the date to the next
day after today, and `--1w` sets the date to the previous week before
any current timestamp.


<a id="repeated-tasks"></a>

### Repeated tasks

Some tasks need to be repeated again and again.  Org mode helps to
organize such tasks using a so-called repeater in a `DEADLINE`,
`SCHEDULED`, or plain timestamps<sup><a id="fnr.66" class="footref" href="25-footnotes.md#fn.66" role="doc-backlink">66</a></sup>.  In the following example:

```
** TODO Pay the rent
   DEADLINE: <2005-10-01 Sat +1m>
```

the `+1m` is a repeater; the intended interpretation is that the task
has a deadline on `<2005-10-01>` and repeats itself every (one) month
starting from that time.  You can use yearly, monthly, weekly, daily
and hourly repeat cookies by using the `y`, `m`, `w`, `d` and `h`
letters.  If you need both a repeater and a special warning period in
a deadline entry, the repeater should come first and the warning
period last

    DEADLINE: <2005-10-01 Sat +1m -3d>

Deadlines and scheduled items produce entries in the agenda when they
are over-due, so it is important to be able to mark such an entry as
done once you have done so.  When you mark a `DEADLINE` or a
`SCHEDULED` with the TODO keyword `DONE`, it no longer produces
entries in the agenda.  The problem with this is, however, is that
then also the *next* instance of the repeated entry will not be
active.  Org mode deals with this in the following way: when you try
to mark such an entry as done, using <kbd>SPC m t</kbd>, it shifts the
base date of the repeating timestamp by the repeater interval, and
immediately sets the entry state back to TODO<sup><a id="fnr.67" class="footref" href="25-footnotes.md#fn.67" role="doc-backlink">67</a></sup>.  In the example above, setting the
state to `DONE` would actually switch the date like this:

```
** TODO Pay the rent
   DEADLINE: <2005-11-01 Tue +1m>
```

When task contains multiple timestamps with repeater interval, all
these timestamps are shifted.

To mark a task with a repeater as DONE, use <kbd>SPC u - 1 SPC m t</kbd>,
i.e., `org-todo` with a numeric prefix argument of `-1`.

A timestamp<sup><a id="fnr.68" class="footref" href="25-footnotes.md#fn.68" role="doc-backlink">68</a></sup> is added under the deadline, to keep a record that
you actually acted on the previous instance of this deadline.

As a consequence of shifting the base date, this entry is no longer
visible in the agenda when checking past dates, but all future
instances will be visible.

With the `+1m` cookie, the date shift is always exactly one month.  So
if you have not paid the rent for three months, marking this entry
DONE still keeps it as an overdue deadline.  Depending on the task,
this may not be the best way to handle it.  For example, if you forgot
to call your father for 3 weeks, it does not make sense to call him
3 times in a single day to make up for it.  Finally, there are tasks,
like changing batteries, which should always repeat a certain time
*after* the last time you did it.  For these tasks, Org mode has
special repeaters `++` and `.+`.  For example:

```
** TODO Call Father
   DEADLINE: <2008-02-10 Sun ++1w>
   Marking this as DONE shifts the date by at least one week, but also
   by as many weeks as it takes to get this date into the future.
   However, it stays on a Sunday, even if you called and marked it
   done on Saturday.

** TODO Empty kitchen trash
   DEADLINE: <2008-02-08 Fri 20:00 ++1d>
   Marking this as DONE shifts the date by at least one day, and also
   by as many days as it takes to get the timestamp into the future.
   Since there is a time in the timestamp, the next deadline in the
   future will be on today's date if you complete the task before
   20:00.

** TODO Check the batteries in the smoke detectors
   DEADLINE: <2005-11-01 Tue .+1m>
   Marking this as DONE shifts the date to one month after today.

** TODO Wash my hands
   DEADLINE: <2019-04-05 08:00 Fri .+1h>
   Marking this as DONE shifts the date to exactly one hour from now.
```

You may have both scheduling and deadline information for a specific
task.  If the repeater is set for the scheduling information only, you
probably want the repeater to be ignored after the deadline.  If so,
set the variable `org-agenda-skip-scheduled-repeats-after-deadline` to
`t`.  However, any scheduling information without a repeater is no
longer relevant once the task is done, and thus, removed upon
repeating the task.  If you want both scheduling and deadline
information to repeat after the same interval, set the same repeater
for both timestamps.

An alternative to using a repeater is to create a number of copies of
a task subtree, with dates shifted in each copy.  The command
<kbd>SPC m s c</kbd> was created for this purpose; it is described in
[Structure Editing](04-document-structure.md#structure-editing).


<a id="clocking-work-time"></a>

## Clocking Work Time

Org mode allows you to clock the time you spend on specific tasks in
a project.  When you start working on an item, you can start the
clock.  When you stop working on that task, or when you mark the task
done, the clock is stopped and the corresponding time interval is
recorded.  It also computes the total time spent on each
subtree<sup><a id="fnr.69" class="footref" href="25-footnotes.md#fn.69" role="doc-backlink">69</a></sup> of a project.  And it remembers a history or tasks
recently clocked, so that you can jump quickly between a number of
tasks absorbing your time.

To save the clock history across Emacs sessions, use:

```emacs-lisp
(setq org-clock-persist 'history)
(org-clock-persistence-insinuate)
```

When you clock into a new task after resuming Emacs, the incomplete
clock<sup><a id="fnr.70" class="footref" href="25-footnotes.md#fn.70" role="doc-backlink">70</a></sup> is retrieved (see [Resolving idle time](#resolving-idle-time)) and you are prompted
about what to do with it.


<a id="clocking-commands"></a>

### Clocking commands

> **Doom:** From any buffer, <kbd>SPC n c</kbd> (`+org/toggle-last-clock`)
> stops the running clock or restarts the last one, <kbd>SPC n o</kbd> goes to
> the clocked task and <kbd>SPC n C</kbd> cancels the clock.

-   **<kbd>SPC m c i</kbd> (`org-clock-in`):** Start the clock on the current item (clock-in).  This inserts the
    `CLOCK` keyword together with a timestamp.  If this is not the first
    clocking of this item, the multiple `CLOCK` lines are wrapped into
    a `LOGBOOK` drawer (see also the variable `org-clock-into-drawer`).
    You can also overrule the setting of this variable for a subtree by
    setting a `CLOCK_INTO_DRAWER` or `LOG_INTO_DRAWER` property.  When
    called with a <kbd>SPC u</kbd> prefix argument, select the task from
    a list of recently clocked tasks.  With two <kbd>SPC u SPC u</kbd>
    prefixes, clock into the task at point and mark it as the default
    task; the default task is always be available with letter
    <kbd>d</kbd> when selecting a clocking task.  With three <kbd>SPC u SPC u SPC u</kbd> prefixes, force continuous clocking by starting the
    clock when the last clock stopped.
    
    While the clock is running, Org shows the current clocking time in
    the mode line, along with the title of the task.  The clock time
    shown is all time ever clocked in for this task and its children.
    If the task has an effort estimate (see [Effort Estimates](#effort-estimates)), the
    mode line displays the current clocking time against it<sup><a id="fnr.71" class="footref" href="25-footnotes.md#fn.71" role="doc-backlink">71</a></sup>.  If the task is a repeating one (see
    [Repeated tasks](#repeated-tasks)), show only the time since the last reset of the
    task<sup><a id="fnr.72" class="footref" href="25-footnotes.md#fn.72" role="doc-backlink">72</a></sup>.  You can exercise more control over show
    time with the `CLOCK_MODELINE_TOTAL` property.  It may have the
    values `current` to show only the current clocking instance, `today`
    to show all time clocked on this task today&mdash;see also the variable
    `org-extend-today-until`, `all` to include all time, or `auto` which
    is the default<sup><a id="fnr.73" class="footref" href="25-footnotes.md#fn.73" role="doc-backlink">73</a></sup>.  Clicking with <kbd>mouse-1</kbd>
    onto the mode line entry pops up a menu with clocking options.

-   **<kbd>SPC m c o</kbd> (`org-clock-out`):** Stop the clock (clock-out).  This inserts another timestamp at the
    same location where the clock was last started.  It also directly
    computes the resulting time in inserts it after the time range as
    `=>HH:MM`.  See the variable `org-log-note-clock-out` for the
    possibility to record an additional note together with the clock-out
    timestamp<sup><a id="fnr.74" class="footref" href="25-footnotes.md#fn.74" role="doc-backlink">74</a></sup>.

-   **<kbd>SPC m c I</kbd> (`org-clock-in-last`):** Re-clock the last clocked task.  With one <kbd>SPC u</kbd> prefix
    argument, select the task from the clock history.  With two
    <kbd>SPC u</kbd> prefixes, force continuous clocking by starting the
    clock when the last clock stopped.

-   **<kbd>SPC m c e</kbd> (`org-clock-modify-effort-estimate`):** Update the effort estimate for the current clock task.

-   **<kbd>C-c C-c</kbd> or <kbd>SPC m c t</kbd> (`org-evaluate-time-range`):** Recompute the time interval after changing one of the timestamps.
    This is only necessary if you edit the timestamps directly.  If you
    change them with <kbd>C-S-h/j/k/l</kbd> keys, the update is
    automatic.

-   **<kbd>SPC m c =</kbd> (`org-clock-timestamps-up`), <kbd>SPC m c -</kbd> (`org-clock-timestamps-down`):** On CLOCK log lines, increase/decrease both timestamps so that the
    clock duration keeps the same value.

-   **<kbd>M-K</kbd> (`org-timestamp-up`), <kbd>M-J</kbd> (`org-timestamp-down`):** On `CLOCK` log lines, increase/decrease the timestamp at point and
    the one of the previous, or the next, clock timestamp by the same
    duration.  For example, if you hit <kbd>M-K</kbd> to increase
    a clocked-out timestamp by five minutes, then the clocked-in
    timestamp of the next clock is increased by five minutes.
    
    Only `CLOCK` logs created during current Emacs session are
    considered when adjusting next/previous timestamp.

-   **<kbd>SPC m t</kbd> (`org-todo`):** Changing the TODO state of an item to DONE automatically stops the
    clock if it is running in this same item.

-   **<kbd>SPC m c c</kbd> (`org-clock-cancel`):** Cancel the current clock.  This is useful if a clock was started by
    mistake, or if you ended up working on something else.

-   **<kbd>SPC m c g</kbd> (`org-clock-goto`):** Jump to the headline of the currently clocked-in task.  With
    a <kbd>SPC u</kbd> prefix argument, select the target task from a list
    of recently clocked tasks.

-   **<kbd>C-c C-x C-d</kbd> (`org-clock-display`):** Display time summaries for each subtree in the current buffer.  This
    puts overlays at the end of each headline, showing the total time
    recorded under that heading, including the time of any subheadings.
    You can use visibility cycling to study the tree, but the overlays
    disappear when you change the buffer (see variable
    `org-remove-highlights-with-change`) or press <kbd>C-c C-c</kbd>.

The <kbd>g D l</kbd> key may be used in the agenda (see [Weekly/daily agenda](13-agenda-views.md#weekly-daily-agenda)) to show which tasks have been worked on or closed during
a day.

**Important:** note that both `org-clock-out` and `org-clock-in-last`
can have a global key binding and do not modify the window disposition.


<a id="the-clock-table"></a>

### The clock table

Org mode can produce quite complex reports based on the time clocking
information.  Such a report is called a *clock table*, because it is
formatted as one or several Org tables.

-   **`org-clock-report`:** Insert or update a clock table.  When called with a prefix argument,
    jump to the first clock table in the current document and update it.
    The clock table includes archived trees.
    
    This command can be invoked by calling
    `org-dynamic-block-insert-dblock` (<kbd>C-c C-x x</kbd>) and
    selecting &ldquo;clocktable&rdquo; (see [Dynamic Blocks](20-hacking.md#dynamic-blocks)).

-   **<kbd>C-c C-c</kbd> or <kbd>C-c C-x C-u</kbd> (`org-dblock-update`):** Update dynamic block at point.  Point needs to be in the `BEGIN`
    line of the dynamic block.

-   **<kbd>SPC u C-c C-x C-u</kbd>:** Update all dynamic blocks (see [Dynamic Blocks](20-hacking.md#dynamic-blocks)).  This is useful if
    you have several clock table blocks in a buffer.

-   **<kbd>C-S-h</kbd>, <kbd>C-S-l</kbd> (`org-clocktable-try-shift`):** Shift the current `:block` interval and update the table.  Point
    needs to be in the `#+BEGIN: clocktable` line for this command.  If
    `:block` is `today`, it is shifted to `today-1`, etc.

Here is an example of the frame for a clock table as it is inserted
into the buffer by `org-clock-report`:

```
#+BEGIN: clocktable :maxlevel 2 :emphasize nil :scope file
#+END:
```

The `#+BEGIN` line contains options to define the scope, structure,
and formatting of the report.  Defaults for all these options can be
configured in the variable `org-clocktable-defaults`.

First there are options that determine which clock entries are to
be selected:

-   **`:maxlevel`:** Maximum level depth to which times are listed in the table.  Clocks
    at deeper levels are summed into the upper level.

-   **`:scope`:** The scope to consider.  This can be any of the following:
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>nil</code></td>
    <td class="org-left">the current buffer or narrowed region</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>file</code></td>
    <td class="org-left">the full current buffer</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>subtree</code></td>
    <td class="org-left">the subtree where the clocktable is located</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>treeN</code></td>
    <td class="org-left">the surrounding level N tree, for example <code>tree3</code></td>
    </tr>
    
    <tr>
    <td class="org-left"><code>tree</code></td>
    <td class="org-left">the surrounding level 1 tree</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>agenda</code></td>
    <td class="org-left">all agenda files</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>("file" ...)</code></td>
    <td class="org-left">scan these files</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>FUNCTION</code></td>
    <td class="org-left">scan files returned by calling FUNCTION with no argument</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>file-with-archives</code></td>
    <td class="org-left">current file and its archives</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>agenda-with-archives</code></td>
    <td class="org-left">all agenda files, including archives</td>
    </tr>
    </tbody>
    </table>

-   **`:block`:** The time block to consider.  This block is specified either
    absolutely, or relative to the current time and may be any of these
    formats:
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>2007-12-31</code></td>
    <td class="org-left">New year eve 2007</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>2007-12</code></td>
    <td class="org-left">December 2007</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>2007-W50</code></td>
    <td class="org-left">ISO-week 50 in 2007</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>2007-Q2</code></td>
    <td class="org-left">2nd quarter in 2007</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>2007</code></td>
    <td class="org-left">the year 2007</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>today</code>, <code>yesterday</code>, <code>today-N</code></td>
    <td class="org-left">a relative day</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>thisweek</code>, <code>lastweek</code>, <code>thisweek-N</code></td>
    <td class="org-left">a relative week</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>thismonth</code>, <code>lastmonth</code>, <code>thismonth-N</code></td>
    <td class="org-left">a relative month</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>thisyear</code>, <code>lastyear</code>, <code>thisyear-N</code></td>
    <td class="org-left">a relative year</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>untilnow</code><sup><a id="fnr.75" class="footref" href="25-footnotes.md#fn.75" role="doc-backlink">75</a></sup></td>
    <td class="org-left">all clocked time ever</td>
    </tr>
    </tbody>
    </table>
    
    When this option is not set, Org falls back to the value in
    `org-clock-display-default-range`, which defaults to the current
    year.
    
    Use <kbd>C-S-h</kbd> or <kbd>C-S-l</kbd> to shift the time
    interval.

-   **`:tstart`:** A time string specifying when to start considering times.  Relative
    times like `"<-2w>"` can also be used.  See [Matching tags and properties](13-agenda-views.md#matching-tags-and-properties) for relative time syntax.

-   **`:tend`:** A time string specifying when to stop considering times.  Relative
    times like `"<now>"` can also be used.  See [Matching tags and properties](13-agenda-views.md#matching-tags-and-properties) for relative time syntax.

-   **`:wstart`:** The starting day of the week.  The default is 1 for Monday.

-   **`:mstart`:** The starting day of the month.  The default is 1 for the first.

-   **`:step`:** Set to `day`, `week`, `semimonth`, `month`, `quarter`, or `year` to split the
    table into chunks.  To use this, either `:block`, or `:tstart` and
    `:tend` are required.

-   **`:stepskip0`:** When non-`nil`, do not show steps that have zero time.

-   **`:fileskip0`:** When non-`nil`, do not show table sections from files which did not
    contribute.

-   **`:match`:** A tags match to select entries that should contribute.  See
    [Matching tags and properties](13-agenda-views.md#matching-tags-and-properties) for the match syntax.

Then there are options that determine the formatting of the table.
There options are interpreted by the function
`org-clocktable-write-default`, but you can specify your own function
using the `:formatter` parameter.

-   **`:emphasize`:** When non-`nil`, emphasize level one and level two items.

-   **`:lang`:** Language<sup><a id="fnr.76" class="footref" href="25-footnotes.md#fn.76" role="doc-backlink">76</a></sup> to use for descriptive cells
    like &ldquo;Task&rdquo;.

-   **`:link`:** Link the item headlines in the table to their origins.

-   **`:narrow`:** An integer to limit the width of the headline column in the Org
    table.  If you write it like `50!`, then the headline is also
    shortened during export.

-   **`:indent`:** Indent each headline field according to its level.

-   **`:filetitle`:** Show title in the file column if the file has a `#+title`.

-   **`:hidefiles`:** Hide the file column when multiple files are used to produce the
    table.

-   **`:tcolumns`:** Number of columns to be used for times.  If this is smaller than
    `:maxlevel`, lower levels are lumped into one column.

-   **`:level`:** Should a level number column be included?

-   **`:sort`:** A cons cell containing the column to sort and a sorting type.  E.g.,
    `:sort (1 . ?a)` sorts the first column alphabetically.

-   **`:compact`:** Abbreviation for `:level nil :indent t :narrow 40! :tcolumns 1`.
    All are overwritten except if there is an explicit `:narrow`.

-   **`:timestamp`:** A timestamp for the entry, when available.  Look for `SCHEDULED`,
    `DEADLINE`, `TIMESTAMP` and `TIMESTAMP_IA` special properties (see
    [Special Properties](09-properties-and-columns.md#special-properties)), in this order.

-   **`:tags`:** When this flag is non-`nil`, show the headline&rsquo;s tags.

-   **`:properties`:** List of properties shown in the table.  Each property gets its own
    column.

-   **`:inherit-props`:** When this flag is non-`nil`, the values for `:properties` are
    inherited.

-   **`:formula`:** Content of a `TBLFM` keyword to be added and evaluated.  As
    a special case, `:formula %` adds a column with % time.  If you do
    not specify a formula here, any existing formula below the clock
    table survives updates and is evaluated.

-   **`:formatter`:** A function to format clock data and insert it into the buffer.

To get a clock summary of the current level 1 tree, for the current
day, you could write:

```
#+BEGIN: clocktable :maxlevel 2 :block today :scope tree1 :link t
#+END:
```

To use a specific time range you could write<sup><a id="fnr.77" class="footref" href="25-footnotes.md#fn.77" role="doc-backlink">77</a></sup>

```
#+BEGIN: clocktable :tstart "<2006-08-10 Thu 10:00>"
                    :tend "<2006-08-10 Thu 12:00>"
#+END:
```

A range starting a week ago and ending right now could be written as

```
#+BEGIN: clocktable :tstart "<-1w>" :tend "<now>"
#+END:
```

A summary of the current subtree with % times would be

```
#+BEGIN: clocktable :scope subtree :link t :formula %
#+END:
```

A horizontally compact representation of everything clocked during
last week would be

```
#+BEGIN: clocktable :scope agenda :block lastweek :compact t
#+END:
```


<a id="resolving-idle-time-and-continuous-clocking"></a>

### Resolving idle time and continuous clocking


<a id="resolving-idle-time"></a>

#### Resolving idle time

If you clock in on a work item, and then walk away from your
computer&mdash;perhaps to take a phone call&mdash;you often need to
&ldquo;resolve&rdquo; the time you were away by either subtracting it from the
current clock, or applying it to another one.

By customizing the variable `org-clock-idle-time` to some integer,
such as 10 or 15, Emacs can alert you when you get back to your
computer after being idle for that many minutes<sup><a id="fnr.78" class="footref" href="25-footnotes.md#fn.78" role="doc-backlink">78</a></sup>, and ask what
you want to do with the idle time.  There will be a question waiting
for you when you get back, indicating how much idle time has passed
constantly updated with the current amount, as well as a set of
choices to correct the discrepancy:

-   **<kbd>k</kbd>:** To keep some or all of the minutes and stay clocked in, press
    <kbd>k</kbd>.  Org asks how many of the minutes to keep.  Press
    <kbd>RET</kbd> to keep them all, effectively changing nothing, or
    enter a number to keep that many minutes.

-   **<kbd>K</kbd>:** If you use the shift key and press <kbd>K</kbd>, it keeps however
    many minutes you request and then immediately clock out of that
    task.  If you keep all the minutes, this is the same as just
    clocking out of the current task.

-   **<kbd>s</kbd>:** To keep none of the minutes, use <kbd>s</kbd> to subtract all the
    away time from the clock, and then check back in from the moment you
    returned.

-   **<kbd>S</kbd>:** To keep none of the minutes and just clock out at the start of the
    away time, use the shift key and press <kbd>S</kbd>.  Remember that
    using shift always leave you clocked out, no matter which option you
    choose.

-   **<kbd>C</kbd>:** To cancel the clock altogether, use <kbd>C</kbd>.  Note that if
    instead of canceling you subtract the away time, and the resulting
    clock amount is less than a minute, the clock is still canceled
    rather than cluttering up the log with an empty entry.

What if you subtracted those away minutes from the current clock, and
now want to apply them to a new clock?  Simply clock in to any task
immediately after the subtraction.  Org will notice that you have
subtracted time &ldquo;on the books&rdquo;, so to speak, and will ask if you want
to apply those minutes to the next task you clock in on.

There is one other instance when this clock resolution magic occurs.
Say you were clocked in and hacking away, and suddenly your cat chased
a mouse who scared a hamster that crashed into your UPS&rsquo;s power
button!  You suddenly lose all your buffers, but thanks to auto-save
you still have your recent Org mode changes, including your last clock
in.

If you restart Emacs and clock into any task, Org will notice that you
have a dangling clock which was never clocked out from your last
session.  Using that clock&rsquo;s starting time as the beginning of the
unaccounted-for period, Org will ask how you want to resolve that
time.  The logic and behavior is identical to dealing with away time
due to idleness; it is just happening due to a recovery event rather
than a set amount of idle time.

You can also check all the files visited by your Org agenda for
dangling clocks at any time using <kbd>M-x org-resolve-clocks RET</kbd> (or <kbd>SPC m c r</kbd>).


<a id="continuous-clocking"></a>

#### Continuous clocking

You may want to start clocking from the time when you clocked out the
previous task.  To enable this systematically, set
`org-clock-continuously` to non-`nil`.  Each time you clock in, Org
retrieves the clock-out time of the last clocked entry for this
session, and start the new clock from there.

If you only want this from time to time, use three universal prefix
arguments with `org-clock-in` and two <kbd>SPC u SPC u</kbd> with
`org-clock-in-last`.


<a id="clocking-out-automatically-after-some-idle-time"></a>

#### Clocking out automatically after some idle time

When you often forget to clock out before being idle, and you don&rsquo;t
want to manually set the clocking time to take into account, you can
set `org-clock-auto-clockout-timer` to a number of seconds and add
`(org-clock-auto-clockout-insinuate)` to your `.emacs` file.

When the clock is running and Emacs is idle for more than this number
of seconds, the clock will be clocked out automatically.

Use `M-x org-clock-toggle-auto-clockout RET` to temporarily turn this
on or off.


<a id="effort-estimates"></a>

## Effort Estimates

If you want to plan your work in a very detailed way, or if you need
to produce offers with quotations of the estimated work effort, you
may want to assign effort estimates to entries.  If you are also
clocking your work, you may later want to compare the planned effort
with the actual working time, a great way to improve planning
estimates.

Effort estimates are stored in a special property `EFFORT`.  Multiple
formats are supported, such as `3:12`, `1:23:45`, or `1d3h5min`; see
the file `org-duration.el` for more detailed information about the
format.

You can set the effort for an entry with the following commands:

-   **<kbd>SPC m c E</kbd>  (`org-set-effort`):** Set the effort estimate for the current entry.  With a prefix
    argument, set it to the next allowed value&mdash;see below.  This
    command is also accessible from the agenda with the <kbd>c e</kbd>
    key.

-   **<kbd>SPC m c e</kbd> (`org-clock-modify-effort-estimate`):** Modify the effort estimate of the item currently being clocked.

Clearly the best way to work with effort estimates is through column
view (see [Column View](09-properties-and-columns.md#column-view)).  You should start by setting up discrete
values for effort estimates, and a `COLUMNS` format that displays
these values together with clock sums&mdash;if you want to clock your
time.  For a specific buffer you can use:

```
#+PROPERTY: Effort_ALL 0 0:10 0:30 1:00 2:00 3:00 4:00 5:00 6:00 7:00
#+COLUMNS: %40ITEM(Task) %17Effort(Estimated Effort){:} %CLOCKSUM
```

or, even better, you can set up these values globally by customizing
the variables `org-global-properties` and
`org-columns-default-format`.  In particular if you want to use this
setup also in the agenda, a global setup may be advised.

The way to assign estimates to individual items is then to switch to
column mode, and to use <kbd>n</kbd> and <kbd>p</kbd> to
change the value.  The values you enter are immediately summed up in
the hierarchy.  In the column next to it, any clocked time is
displayed.

If you switch to column view in the daily/weekly agenda, the effort
column summarizes the estimated work effort for each day<sup><a id="fnr.79" class="footref" href="25-footnotes.md#fn.79" role="doc-backlink">79</a></sup>, and you can use this to find
space in your schedule.  To get an overview of the entire part of the
day that is committed, you can set the option
`org-agenda-columns-add-appointments-to-effort-sum`.  The appointments
on a day that take place over a specified time interval are then also
added to the load estimate of the day.

Effort estimates can be used in secondary agenda filtering that is
triggered with the <kbd>\ /</kbd> key in the agenda (see [Commands in the Agenda Buffer](13-agenda-views.md#commands-in-the-agenda-buffer)).  If you have these estimates defined consistently,
two or three key presses narrow down the list to stuff that fits into
an available time slot.


<a id="taking-notes-with-a-relative-timer"></a>

## Taking Notes with a Relative Timer

Org provides two types of timers.  There is a relative timer that
counts up, which can be useful when taking notes during, for example,
a meeting or a video viewing.  There is also a countdown timer.

The relative and countdown are started with separate commands.

-   **<kbd>C-c C-x 0</kbd> (`org-timer-start`):** Start or reset the relative timer.  By default, the timer is set
    to 0.  When called with a <kbd>SPC u</kbd> prefix, prompt the user for
    a starting offset.  The prompt will default to a timer string at
    point (if any), providing a convenient way to restart taking notes
    after a break in the process.  When called with a double prefix
    argument <kbd>SPC u SPC u</kbd>, change all timer strings in the active
    region by a certain amount.  This can be used to fix timer strings
    if the timer was not started at exactly the right moment.

-   **<kbd>C-c C-x ;</kbd> (`org-timer-set-timer`):** Start a countdown timer.  The user is prompted for a duration.
    `org-timer-default-timer` sets the default countdown value.  Giving
    a numeric prefix argument overrides this default value.  This
    command is available as <kbd>;</kbd> in agenda buffers.

Once started, relative and countdown timers are controlled with the
same commands.

-   **<kbd>C-c C-x .</kbd> (`org-timer`):** Insert a relative time into the buffer.  The first time you use
    this, the timer starts.  Using a prefix argument restarts it.

-   **<kbd>C-c C-x -</kbd> (`org-timer-item`):** Insert a description list item with the current relative time.  With
    a prefix argument, first reset the timer to 0.

-   **<kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup> (`org-insert-heading`):** Once the timer list is started, you can also use <kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup> to
    insert new timer items.

-   **<kbd>C-c C-x ,</kbd> (`org-timer-pause-or-continue`):** Pause the timer, or continue it if it is already paused.

-   **<kbd>C-c C-x _</kbd> (`org-timer-stop`):** Stop the timer.  After this, you can only start a new timer, not
    continue the old one.  This command also removes the timer from the
    mode line.

---

[← Properties and Columns](09-properties-and-columns.md) · [Contents](README.md) · [Refiling and Archiving →](11-refiling-and-archiving.md)
