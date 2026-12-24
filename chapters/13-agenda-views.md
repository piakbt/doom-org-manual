<a id="agenda-views"></a>

# Agenda Views

Due to the way Org works, TODO items, time-stamped items, and tagged
headlines can be scattered throughout a file or even a number of
files.  To get an overview of open action items, or of events that are
important for a particular date, this information must be collected,
sorted and displayed in an organized way.

Org can select items based on various criteria and display them in
a separate buffer.  Six different view types are provided:

-   an *agenda* that is like a calendar and shows information for
    specific dates,

-   a *TODO list* that covers all unfinished action items,

-   a *match view*, showings headlines based on the tags, properties,
    and TODO state associated with them,

-   a *text search view* that shows all entries from multiple files that
    contain specified keywords,

-   a *stuck projects view* showing projects that currently do not move
    along, and

-   *custom views* that are special searches and combinations of
    different views.

The extracted information is displayed in a special *agenda buffer*.
This buffer is read-only, but provides commands to visit the
corresponding locations in the original Org files, and even to edit
these files remotely.

By default, the report ignores commented (see [Comment Lines](15-exporting.md#comment-lines)) and
archived (see [Internal archiving](11-refiling-and-archiving.md#internal-archiving)) entries.  You can override this by
setting `org-agenda-skip-comment-trees` and
`org-agenda-skip-archived-trees` to `nil`.

Two variables control how the agenda buffer is displayed and whether
the window configuration is restored when the agenda exits:
`org-agenda-window-setup` and `org-agenda-restore-windows-after-quit`.


<a id="agenda-files"></a>

## Agenda Files

> **Doom:** `org-agenda-files` is set to `org-directory`, so every `.org`
> file directly in that directory is used, but not those in subdirectories.
> To add one, set the variable in `config.el`:
> 
>     (after! org
>       (setq org-agenda-files '("~/org/" "~/org/projects/")))
> 
> The commands <kbd>C-c [</kbd> and <kbd>C-c ]</kbd> below replace the
> directory with a fixed list of files, so that new files are no longer
> found.

The information to be shown is normally collected from all *agenda
files*, the files listed in the variable `org-agenda-files`<sup><a id="fnr.88" class="footref" href="25-footnotes.md#fn.88" role="doc-backlink">88</a></sup>.  If a
directory is part of this list, all files with the extension `.org` in
this directory are part of the list.

Thus, even if you only work with a single Org file, that file should
be put into the list<sup><a id="fnr.89" class="footref" href="25-footnotes.md#fn.89" role="doc-backlink">89</a></sup>.  You can customize `org-agenda-files`, but the
easiest way to maintain it is through the following commands

-   **<kbd>C-c [</kbd> (`org-agenda-file-to-front`):** Add current file to the list of agenda files.  The file is added to
    the front of the list.  If it was already in the list, it is moved
    to the front.  With a prefix argument, file is added/moved to the
    end.

-   **<kbd>C-c ]</kbd> (`org-remove-file`):** Remove current file from the list of agenda files.

-   **<kbd>C-'</kbd> and <kbd>C-,</kbd> (`org-cycle-agenda-files`):** Cycle through agenda file list, visiting one file after the other.

-   **<kbd>SPC m ,</kbd>:** Command to use an Iswitchb-like interface to switch to and between
    Org buffers.

The Org menu contains the current list of files and can be used to
visit any of them.

If you would like to focus the agenda temporarily on a file not in
this list, or on just one file in the list, or even on only a subtree
in a file, then this can be done in different ways.  For a single
agenda command, you may press <kbd>&lt;</kbd> once or several times in
the dispatcher (see [The Agenda Dispatcher](#the-agenda-dispatcher)).  To restrict the agenda
scope for an extended period, use the following commands:

-   **<kbd>C-c C-x &lt;</kbd> (`org-agenda-set-restriction-lock`):** Restrict the agenda to the current subtree.  If there already is
    a restriction at point, remove it.  When called with a universal
    prefix argument or with point before the first headline in a file,
    set the agenda scope to the entire file.  This restriction remains
    in effect until removed with <kbd>C-c C-x &gt;</kbd>, or by typing
    either <kbd>&lt;</kbd> or <kbd>&gt;</kbd> in the agenda dispatcher.  If
    there is a window displaying an agenda view, the new restriction
    takes effect immediately.

-   **<kbd>C-c C-x &gt;</kbd> (`org-agenda-remove-restriction-lock`):** Remove the restriction created by <kbd>C-c C-x &lt;</kbd>.

When working with Speedbar, you can use the following commands in the
Speedbar frame:

-   **<kbd>&lt;</kbd> (`org-speedbar-set-agenda-restriction`):** Restrict the agenda to the item&mdash;either an Org file or a subtree in
    such a file&mdash;at point in the Speedbar frame.  If agenda is already
    restricted there, remove the restriction.  If there is a window
    displaying an agenda view, the new restriction takes effect
    immediately.

-   **<kbd>&gt;</kbd> (`org-agenda-remove-restriction-lock`):** Remove the restriction.


<a id="the-agenda-dispatcher"></a>

## The Agenda Dispatcher

The views are created through a dispatcher, accessible with <kbd>SPC n a</kbd>.
It displays a menu from which an additional letter is required to
execute a command.  The dispatcher offers the following default
commands:

-   **<kbd>a</kbd>:** Create the calendar-like agenda (see [Weekly/daily agenda](#weekly-daily-agenda)).

-   **<kbd>t</kbd>, <kbd>T</kbd>:** Create a list of all TODO items (see [The global TODO list](#the-global-todo-list)).

-   **<kbd>m</kbd>, <kbd>M</kbd>:** Create a list of headlines matching a given expression (see
    [Matching tags and properties](#matching-tags-and-properties)).

-   **<kbd>s</kbd>:** Create a list of entries selected by a boolean expression of
    keywords and/or regular expressions that must or must not occur in
    the entry.

-   **<kbd>/</kbd>:** Search for a regular expression in all agenda files and additionally
    in the files listed in `org-agenda-text-search-extra-files`.  This
    uses the Emacs command `multi-occur`.  A prefix argument can be used
    to specify the number of context lines for each match, the default
    is 1.

-   **<kbd>#</kbd>:** Create a list of stuck projects (see [Stuck projects](#stuck-projects)).

-   **<kbd>!</kbd>:** Configure the list of stuck projects (see [Stuck projects](#stuck-projects)).

-   **<kbd>&lt;</kbd>:** Restrict an agenda command to the current buffer<sup><a id="fnr.90" class="footref" href="25-footnotes.md#fn.90" role="doc-backlink">90</a></sup>.  If narrowing is in effect restrict to the
    narrowed part of the buffer.  After pressing <kbd>&lt;</kbd>, you still
    need to press the character selecting the command.

-   **<kbd>&lt; &lt;</kbd>:** If there is an active region, restrict the following agenda command
    to the region.  Otherwise, restrict it to the current subtree.
    After pressing <kbd>&lt; &lt;</kbd>, you still need to press the character
    selecting the command.

-   **<kbd>*</kbd>:** Toggle sticky agenda views.  By default, Org maintains only a single
    agenda buffer and rebuilds it each time you change the view, to make
    sure everything is always up-to-date.  If you switch between views
    often and the build time bothers you, you can turn on sticky agenda
    buffers (make this the default by customizing the variable
    `org-agenda-sticky`).  With sticky agendas, the dispatcher only
    switches to the selected view, you need to update it by hand with
    <kbd>g r</kbd> or <kbd>g R</kbd>.  You can toggle sticky agenda view any
    time with `org-toggle-sticky-agenda`.

You can also define custom commands that are accessible through the
dispatcher, just like the default commands.  This includes the
possibility to create extended agenda buffers that contain several
blocks together, for example the weekly agenda, the global TODO list
and a number of special tags matches.  See [Custom Agenda Views](#custom-agenda-views).


<a id="the-built-in-agenda-views"></a>

## The Built-in Agenda Views

In this section we describe the built-in views.


<a id="weekly-daily-agenda"></a>

### Weekly/daily agenda

> **Doom:** The agenda shows ten days, starting three days ago, instead of
> the current week.  For the stock behavior:
> 
>     (after! org
>       (setq org-agenda-span 'week
>             org-agenda-start-day nil
>             org-agenda-start-on-weekday 1))

The purpose of the weekly/daily *agenda* is to act like a page of
a paper agenda, showing all the tasks for the current week or day.

-   **<kbd>SPC n a a</kbd> (`org-agenda-list`):** Compile an agenda for the current week from a list of Org files.
    The agenda shows the entries for each day.  With a numeric prefix
    argument<sup><a id="fnr.91" class="footref" href="25-footnotes.md#fn.91" role="doc-backlink">91</a></sup>&mdash;like <kbd>2 1 SPC n a a</kbd>&mdash;you may
    set the number of days to be displayed.

The default number of days displayed in the agenda is set by the
variable `org-agenda-span`.  This variable can be set to any number of
days you want to see by default in the agenda, or to a span name, such
a `day`, `week`, `month` or `year`.  For weekly agendas, the default
is to start on the previous Monday (see
`org-agenda-start-on-weekday`).  You can also set the start date using
a date shift: `(setq org-agenda-start-day "+10d")` starts the agenda
ten days from today in the future.  `org-agenda-start-on-weekday`
takes precedence over `org-agenda-start-day` in weekly and bi-weekly
agendas.

Remote editing from the agenda buffer means, for example, that you can
change the dates of deadlines and appointments from the agenda buffer.
The commands available in the Agenda buffer are listed in [Commands in the Agenda Buffer](#commands-in-the-agenda-buffer).


<a id="calendar-diary-integration"></a>

#### Calendar/Diary integration

Emacs contains the calendar and diary by Edward&nbsp;M.&nbsp;Reingold.  The
calendar displays a three-month calendar with holidays from different
countries and cultures.  The diary allows you to keep track of
anniversaries, lunar phases, sunrise/set, recurrent appointments
(weekly, monthly) and more.  In this way, it is quite complementary to
Org.  It can be very useful to combine output from Org with the diary.

In order to include entries from the Emacs diary into Org mode&rsquo;s
agenda, you only need to customize the variable

```emacs-lisp
(setq org-agenda-include-diary t)
```

After that, everything happens automatically.  All diary entries
including holidays, anniversaries, etc., are included in the agenda
buffer created by Org mode.  <kbd>C-SPC</kbd>, <kbd>TAB</kbd>, and
<kbd>RET</kbd> can be used from the agenda buffer to jump to the diary
file in order to edit existing diary entries.  The <kbd>i</kbd>
command to insert new entries for the current date works in the agenda
buffer, as well as the commands <kbd>g s</kbd>, <kbd>g m</kbd>, and
<kbd>g C</kbd> to display Sunrise/Sunset times, show lunar phases and to
convert to other calendars, respectively.  <kbd>g c</kbd> can be used to
switch back and forth between calendar and agenda.

If you are using the diary only for expression entries and holidays,
it is faster to not use the above setting, but instead to copy or even
move the entries into an Org file.  Org mode evaluates diary-style
expression entries, and does it faster because there is no overhead
for first creating the diary display.  Note that the expression
entries must start at the left margin, no whitespace is allowed before
them, as seen in the following segment of an Org file:<sup><a id="fnr.92" class="footref" href="25-footnotes.md#fn.92" role="doc-backlink">92</a></sup>

```
* Holidays
  :PROPERTIES:
  :CATEGORY: Holiday
  :END:
%%(org-calendar-holiday)   ; special function for holiday names

* Birthdays
  :PROPERTIES:
  :CATEGORY: Ann
  :END:
%%(org-anniversary 1956  5 14) Arthur Dent is %d years old
%%(org-anniversary 1869 10  2) Mahatma Gandhi would be %d years old
```


<a id="anniversaries-from-bbdb"></a>

#### Anniversaries from BBDB

If you are using the Insidious Big Brother Database to store your
contacts, you very likely prefer to store anniversaries in BBDB rather
than in a separate Org or diary file.  Org supports this and can show
BBDB anniversaries as part of the agenda.  All you need to do is to
add the following to one of your agenda files:

```
* Anniversaries
  :PROPERTIES:
  :CATEGORY: Anniv
  :END:
%%(org-bbdb-anniversaries)
```

You can then go ahead and define anniversaries for a BBDB record.
Basically, you need a field named `anniversary` for the BBDB record
which contains the date in the format `YYYY-MM-DD` or `MM-DD`,
followed by a space and the class of the anniversary (`birthday`,
`wedding`, or a format string).  If you omit the class, it defaults to
`birthday`.  Here are a few examples, the header for the file
`ol-bbdb.el` contains more detailed information.

```
1973-06-22
06-22
1955-08-02 wedding
2008-04-14 %s released version 6.01 of Org mode, %d years ago
```

After a change to BBDB, or for the first agenda display during an
Emacs session, the agenda display suffers a short delay as Org updates
its hash with anniversaries.  However, from then on things will be
very fast, much faster in fact than a long list of
`%%(diary-anniversary)` entries in an Org or Diary file.

If you would like to see upcoming anniversaries with a bit of
forewarning, you can use the following instead:

```
* Anniversaries
  :PROPERTIES:
  :CATEGORY: Anniv
  :END:
%%(org-bbdb-anniversaries-future 3)
```

That will give you three days&rsquo; warning: on the anniversary date itself
and the two days prior.  The argument is optional: if omitted, it
defaults to 7.


<a id="appointment-reminders"></a>

#### Appointment reminders

Org can interact with Emacs appointments notification facility.  To
add the appointments of your agenda files, use the command
`org-agenda-to-appt`.  This command lets you filter through the list
of your appointments and add only those belonging to a specific
category or matching a regular expression.  It also reads
a `APPT_WARNTIME` property which overrides the value of
`appt-message-warning-time` for this appointment.  See the docstring
for details.


<a id="the-global-todo-list"></a>

### The global TODO list

The global TODO list contains all unfinished TODO items formatted and
collected into a single place.

-   **<kbd>SPC n a t</kbd> (`org-todo-list`):** Show the global TODO list.  This collects the TODO items from all
    agenda files (see [Agenda Views](#agenda-views)) into a single buffer.  By default,
    this lists items with a state that is not a DONE state.  The buffer
    is in Agenda mode, so there are commands to examine and manipulate
    the TODO entries directly from that buffer (see [Commands in the Agenda Buffer](#commands-in-the-agenda-buffer)).

-   **<kbd>SPC n a T</kbd> (`org-todo-list`):** Like the above, but allows selection of a specific TODO keyword.
    You can also do this by specifying a prefix argument to
    <kbd>t</kbd>.  You are prompted for a keyword, and you may also
    specify several keywords by separating them with `|` as the boolean
    OR operator.  With a numeric prefix, the Nth keyword in
    `org-todo-keywords` is selected.
    
    The <kbd>g r</kbd> key in the agenda buffer regenerates it, and you
    can give a prefix argument to this command to change the selected
    TODO keyword, for example <kbd>3 g r</kbd>.  If you often need
    a search for a specific keyword, define a custom command for it (see
    [The Agenda Dispatcher](#the-agenda-dispatcher)).
    
    Matching specific TODO keywords can also be done as part of a tags
    search (see [Tag Searches](08-tags.md#tag-searches)).

Remote editing of TODO items means that you can change the state of
a TODO entry with a single key press.  The commands available in the
TODO list are described in [Commands in the Agenda Buffer](#commands-in-the-agenda-buffer).

Normally the global TODO list simply shows all headlines with TODO
keywords.  This list can become very long.  There are two ways to keep
it more compact:

-   Some people view a TODO item that has been *scheduled* for execution
    or have a *deadline* (see [Timestamps](10-dates-and-times.md#timestamps)) as no longer *open*.
    Configure the variables `org-agenda-todo-ignore-scheduled` to
    exclude some or all scheduled items from the global TODO list,
    `org-agenda-todo-ignore-deadlines` to exclude some or all items with
    a deadline set, `org-agenda-todo-ignore-timestamp` to exclude some
    or all items with an active timestamp other than a DEADLINE or
    a SCHEDULED timestamp and/or `org-agenda-todo-ignore-with-date` to
    exclude items with at least one active timestamp.

-   TODO items may have sublevels to break up the task into subtasks.
    In such cases it may be enough to list only the highest level TODO
    headline and omit the sublevels from the global list.  Configure the
    variable `org-agenda-todo-list-sublevels` to get this behavior.


<a id="matching-tags-and-properties"></a>

### Matching tags and properties

If headlines in the agenda files are marked with *tags* (see [Tags](08-tags.md#tags)),
or have properties (see [Properties and Columns](09-properties-and-columns.md#properties-and-columns)), you can select
headlines based on this metadata and collect them into an agenda
buffer.  The match syntax described here also applies when creating
sparse trees with <kbd>SPC m s s m</kbd>.

-   **<kbd>SPC n a m</kbd> (`org-tags-view`):** Produce a list of all headlines that match a given set of tags.  The
    command prompts for a selection criterion, which is a boolean logic
    expression with tags, like `+work+urgent-withboss` or `work|home`
    (see [Tags](08-tags.md#tags)).  If you often need a specific search, define a custom
    command for it (see [The Agenda Dispatcher](#the-agenda-dispatcher)).

-   **<kbd>SPC n a M</kbd> (`org-tags-view`):** Like <kbd>m</kbd>, but only select headlines that are also TODO
    items.  To exclude scheduled/deadline items, see the variable
    `org-agenda-tags-todo-honor-ignore-options`.  Matching specific TODO
    keywords together with a tags match is also possible, see [Tag Searches](08-tags.md#tag-searches).

The commands available in the tags list are described in [Commands in the Agenda Buffer](#commands-in-the-agenda-buffer).

A search string can use Boolean operators `&` for AND and `|` for OR.
`&` binds more strongly than `|`.  Parentheses are currently not
implemented.  Each element in the search is either a tag, a regular
expression matching tags, or an expression like `PROPERTY OPERATOR
VALUE` with a comparison operator, accessing a property value.  Each
element may be preceded by `-` to select against it, and `+` is
syntactic sugar for positive selection.  The AND operator `&` is
optional when `+` or `-` is present.  Here are some examples, using
only tags.

-   **`+work-boss`:** Select headlines tagged `work`, but discard those also tagged
    `boss`.

-   **`work|laptop`:** Selects lines tagged `work` or `laptop`.

-   **`work|laptop+night`:** Like before, but require the `laptop` lines to be tagged also
    `night`.

Instead of a tag, you may also specify a regular expression enclosed
in curly braces (see [Regular Expressions](19-miscellaneous.md#regular-expressions)).  For example,
`work+{^boss.*}` matches headlines that contain the tag `:work:` and
any tag *starting* with `boss`.

Group tags (see [Tag Hierarchy](08-tags.md#tag-hierarchy)) are expanded as regular expressions.
E.g., if `work` is a group tag for the group `:work:lab:conf:`, then
searching for `work` also searches for `{\(?:work\|lab\|conf\)}` and
searching for `-work` searches for all headlines but those with one of
the tags in the group (i.e., `-{\(?:work\|lab\|conf\)}`).

You may also test for properties (see [Properties and Columns](09-properties-and-columns.md#properties-and-columns)) at the
same time as matching tags.  The properties may be real properties, or
special properties that represent other metadata (see [Special Properties](09-properties-and-columns.md#special-properties)).  For example, the property `TODO` represents the TODO
keyword of the entry.  Or, the property `LEVEL` represents the level
of an entry.  So searching `+LEVEL=3+boss-TODO`&ldquo;DONE&rdquo;= lists all level
three headlines that have the tag `boss` and are *not* marked with the
TODO keyword `DONE`.  In buffers with `org-odd-levels-only` set,
`LEVEL` does not count the number of stars, but `LEVEL=2` corresponds
to 3 stars etc.

Here are more examples:

-   **`work+TODO`&ldquo;WAITING&rdquo;=:** Select `work`-tagged TODO lines with the specific TODO keyword
    `WAITING`.

-   **`work+TODO`&ldquo;WAITING&rdquo;|home+TODO=&ldquo;WAITING&rdquo;=:** Waiting tasks both at work and at home.

When matching properties, a number of different operators can be used
to test the value of a property.  Here is a complex example:

```
+work-boss+PRIORITY="A"+Coffee="unlimited"+Effort<*2
         +With={Sarah\|Denny}+SCHEDULED>="<2008-10-11>"
```

The type of comparison depends on how the comparison value is written:

-   If the comparison value is a plain number, a numerical comparison is
    done, and the allowed operators are `<`, `=`, `>`, `<=`, `>=`, and
    `<>`.  As a synonym for the equality operator `=`, there is also
    `==`; `!=` and `/=` are synonyms of the inequality operator `<>`.

-   If the comparison value is enclosed in double-quotes, a string
    comparison is done, and the same operators are allowed.

-   If the comparison value is enclosed in double-quotes *and* angular
    brackets (like `DEADLINE<`&ldquo;<span class="timestamp-wrapper"><span class="timestamp">&lt;2008-12-24 Wed 18:30&gt;</span></span>&rdquo;`), both values are
      assumed to be date/time specifications in the standard Org way, and
      the comparison is done accordingly.  Valid values also include
      ="<now>"` for now (including time), `"<today>"`, and `"<tomorrow>"`
    for these days at 0:00 hours, i.e., without a time specification.
    You can also use strings like `"<+5d>"` or `"<-2m>"` with units `d`,
    `w`, `m`, and `y` for day, week, month, and year, respectively.

-   If the comparison value is enclosed in curly braces, a regexp match
    is performed, with `=` meaning that the regexp matches the property
    value, and `<>` meaning that it does not match.

-   All operators may be optionally followed by an asterisk `*`, like in
    `<*`, `!=*`, etc.  Such *starred operators* work like their regular,
    unstarred counterparts except that they match only headlines where
    the tested property is actually present.  This is most useful for
    search terms that logically exclude results, like the inequality
    operator.

So the search string in the example finds entries tagged `work` but
not `boss`, which also have a priority value `A`, a `Coffee` property
with the value `unlimited`, an `EFFORT` property that is numerically
smaller than 2, a `With` property that is matched by the regular
expression `Sarah\|Denny`, and that are scheduled on or after October
11, 2008.

Note that the test on the `EFFORT` property uses operator `<*`, so
that the search result will include only entries that actually have an
`EFFORT` property defined and with numerical value smaller than 2.
With the regular `<` operator, the search would handle entries without
an `EFFORT` property as having a zero effort and would include them in
the result as well.

You can use all characters valid in property names when matching
properties.  However, you have to quote some characters in property
names with backslashes when using them in search strings, namely all
characters different from alphanumerics and underscores<sup><a id="fnr.93" class="footref" href="25-footnotes.md#fn.93" role="doc-backlink">93</a></sup>.  For example, to search for all entries having
a property `boss-prio`, `boss:prio`, or `boss\prio`, respectively,
with value `C`, use search strings

```
boss\-prio="C"
boss\:prio="C"
boss\\prio="C"
```

You can configure Org mode to use property inheritance during
a search, but beware that this can slow down searches considerably.
See [Property Inheritance](09-properties-and-columns.md#property-inheritance), for details.

For backward compatibility, and also for typing speed, there is also
a different way to test TODO states in a search.  For this, terminate
the tags/property part of the search string (which may include several
terms connected with `|`) with a `/` and then specify a Boolean
expression just for TODO keywords.  The syntax is then similar to that
for tags, but should be applied with care: for example, a positive
selection on several TODO keywords cannot meaningfully be combined
with boolean AND.  However, *negative selection* combined with AND can
be meaningful.  To make sure that only lines are checked that actually
have any TODO keyword (resulting in a speed-up), use <kbd>SPC n a M</kbd>, or equivalently start the TODO part after the slash
with `!`.  Using <kbd>SPC n a M</kbd> or `/!` does not match
TODO keywords in a DONE state.  Examples:

-   **`work/WAITING`:** Same as `work+TODO`&ldquo;WAITING&rdquo;=.

-   **`work/!-WAITING-NEXT`:** Select `work`-tagged TODO lines that are neither `WAITING` nor
    `NEXT`.

-   **`work/!+WAITING|+NEXT`:** Select `work`-tagged TODO lines that are either `WAITING` or `NEXT`.


<a id="search-view"></a>

### Search view

This agenda view is a general text search facility for Org mode
entries.  It is particularly useful to find notes.

-   **<kbd>SPC n a s</kbd> (`org-search-view`):** This is a special search that lets you select entries by matching
    a substring or specific words using a boolean logic.

For example, the search string `computer equipment` matches entries
that contain `computer equipment` as a substring, even if the two
words are separated by more space or a line break.

Search view can also search for specific keywords in the entry, using
Boolean logic.  The search string `+computer
+wifi -ethernet -{8\.11[bg]}` matches note entries that contain the
keywords `computer` and `wifi`, but not the keyword `ethernet`, and
which are also not matched by the regular expression `8\.11[bg]`,
meaning to exclude both `8.11b` and `8.11g`.  The first `+` is
necessary to turn on boolean search, other `+` characters are
optional.  For more details, see the docstring of the command
`org-search-view`.

You can incrementally and conveniently adjust a boolean search from
the agenda search view with the following keys

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><kbd>+</kbd></td>
<td class="org-left">Add a positive search word</td>
</tr>

<tr>
<td class="org-left"><kbd>-</kbd></td>
<td class="org-left">Add a negative search word</td>
</tr>
</tbody>
</table>

To add a positive or negative regular expression, run
`org-agenda-manipulate-query-add-re` or
`org-agenda-manipulate-query-subtract-re` with <kbd>SPC :</kbd>.

Note that in addition to the agenda files, this command also searches
the files listed in `org-agenda-text-search-extra-files`.


<a id="stuck-projects"></a>

### Stuck projects

If you are following a system like David Allen&rsquo;s GTD to organize your
work, one of the &ldquo;duties&rdquo; you have is a regular review to make sure
that all projects move along.  A *stuck* project is a project that has
no defined next actions, so it never shows up in the TODO lists Org
mode produces.  During the review, you need to identify such projects
and define next actions for them.

-   **<kbd>SPC n a #</kbd> (`org-agenda-list-stuck-projects`):** List projects that are stuck.

-   **<kbd>SPC n a !</kbd>:** Customize the variable `org-stuck-projects` to define what a stuck
    project is and how to find it.

You almost certainly need to configure this view before it works for
you.  The built-in default assumes that all your projects are level-2
headlines, and that a project is not stuck if it has at least one
entry marked with a TODO keyword `TODO` or `NEXT` or `NEXTACTION`.

Let&rsquo;s assume that you, in your own way of using Org mode, identify
projects with a tag `:PROJECT:`, and that you use a TODO keyword
`MAYBE` to indicate a project that should not be considered yet.
Let&rsquo;s further assume that the TODO keyword `DONE` marks finished
projects, and that `NEXT` and `TODO` indicate next actions.  The tag
`:@shop:` indicates shopping and is a next action even without the
NEXT tag.  Finally, if the project contains the special word `IGNORE`
anywhere, it should not be listed either.  In this case you would
start by identifying eligible projects with a tags/TODO match (see
[Tag Searches](08-tags.md#tag-searches)) `+PROJECT/-MAYBE-DONE`, and then check for `TODO`,
`NEXT`, `@shop`, and `IGNORE` in the subtree to identify projects that
are not stuck.  The correct customization for this is:

```emacs-lisp
(setq org-stuck-projects
      '("+PROJECT/-MAYBE-DONE" ("NEXT" "TODO") ("@shop")
        "\\<IGNORE\\>"))
```

Note that if a project is identified as non-stuck, the subtree of this
entry is searched for stuck projects.


<a id="presentation-and-sorting"></a>

## Presentation and Sorting

Before displaying items in an agenda view, Org mode visually prepares
the items and sorts them.  Each item occupies a single line.  The line
starts with a *prefix* that contains the *category* (see [Categories](#categories))
of the item and other important information.  You can customize in
which column tags are displayed through `org-agenda-tags-column`.  You
can also customize the prefix using the option
`org-agenda-prefix-format`.  This prefix is followed by a cleaned-up
version of the outline headline associated with the item.


<a id="categories"></a>

### Categories

The category is a broad label assigned to each agenda item.  By
default, the category is simply derived from the file name, but you
can also specify it with a special line in the buffer, like
this:

    #+CATEGORY: Thesis

If you would like to have a special category for a single entry or
a (sub)tree, give the entry a `CATEGORY` property with the special
category you want to apply as the value.

The display in the agenda buffer looks best if the category is not
longer than 10 characters.  You can set up icons for category by
customizing the `org-agenda-category-icon-alist` variable.


<a id="time-of-day-specifications"></a>

### Time-of-day specifications

Org mode checks each agenda item for a time-of-day specification.  The
time can be part of the timestamp that triggered inclusion into the
agenda, for example

    <2005-05-10 Tue 19:00>

Time ranges can be specified with two timestamps:

    <2005-05-10 Tue 20:30>--<2005-05-10 Tue 22:15>

In the headline of the entry itself, a time(range)&mdash;like `12:45` or a
`8:30-1pm`&mdash;may also appear as plain text<sup><a id="fnr.94" class="footref" href="25-footnotes.md#fn.94" role="doc-backlink">94</a></sup>.

If the agenda integrates the Emacs diary (see [Weekly/daily agenda](#weekly-daily-agenda)),
time specifications in diary entries are recognized as well.

For agenda display, Org mode extracts the time and displays it in
a standard 24-hour format as part of the prefix.  The example times in
the previous paragraphs would end up in the agenda like this:

```
 8:30-13:00 Arthur Dent lies in front of the bulldozer
12:45...... Ford Prefect arrives and takes Arthur to the pub
19:00...... The Vogon reads his poem
20:30-22:15 Marvin escorts the Hitchhikers to the bridge
```

If the agenda is in single-day mode, or for the display of today, the
timed entries are embedded in a time grid, like

```
 8:00...... ------------------
 8:30-13:00 Arthur Dent lies in front of the bulldozer
10:00...... ------------------
12:00...... ------------------
12:45...... Ford Prefect arrives and takes Arthur to the pub
14:00...... ------------------
16:00...... ------------------
18:00...... ------------------
19:00...... The Vogon reads his poem
20:00...... ------------------
20:30-22:15 Marvin escorts the Hitchhikers to the bridge
```

The time grid can be turned on and off with the variable
`org-agenda-use-time-grid`, and can be configured with
`org-agenda-time-grid`.


<a id="sorting-of-agenda-items"></a>

### Sorting of agenda items

Before being inserted into a view, the items are sorted.  How this is
done depends on the type of view.

-   For the daily/weekly agenda, the items for each day are sorted.  The
    default order is to first collect all items containing an explicit
    time-of-day specification.  These entries are shown at the beginning
    of the list, as a *schedule* for the day.  After that, items remain
    grouped in categories, in the sequence given by `org-agenda-files`.
    Within each category, items are sorted by urgency, which is derived
    from the priority (see [Priorities](07-todo-items.md#priorities)), plus additional increments
    for overdue scheduled or deadline items.  The lowest priority is
    scored as 0, the next as 1000, and continues in steps of 1000 until
    reaching the highest priority, e.g., `C`, `B`, `A` are scored as 0,
    1000, and 2000, respectively.

-   For the TODO list, items remain in the order of categories, but
    within each category, sorting takes place according to urgency.  The
    urgency used for sorting derives from the priority cookie, with
    additions depending on how close an item is to its due or scheduled
    date.

-   For tags matches, items are not sorted at all, but just appear in
    the sequence in which they are found in the agenda files.

Sorting can be customized using the variable
`org-agenda-sorting-strategy`, and may also include criteria based on
the estimated effort of an entry (see [Effort Estimates](10-dates-and-times.md#effort-estimates)).


<a id="filtering-limiting-agenda-items"></a>

### Filtering/limiting agenda items

Agenda built-in or custom commands are statically defined.  Agenda
filters and limits allow flexibly narrowing down the list of agenda
entries.

*Filters* only change the visibility of items, are very fast and are
mostly used interactively<sup><a id="fnr.95" class="footref" href="25-footnotes.md#fn.95" role="doc-backlink">95</a></sup>.  You can switch quickly between
different filters without having to recreate the agenda.  *Limits* on
the other hand take effect before the agenda buffer is populated, so
they are mostly useful when defined as local variables within custom
agenda commands.


<a id="filtering-in-the-agenda"></a>

#### Filtering in the agenda

> **Doom:** The filters are under <kbd>s</kbd>, and <kbd>S</kbd> removes them
> all.  The unified filter has no key of its own, because <kbd>/</kbd> searches
> as in Vim.  <kbd>\ /</kbd> reaches it: <kbd>\</kbd> runs the next key with
> its stock meaning.

The general filtering command is `org-agenda-filter`, bound to
<kbd>\ /</kbd>.  Before we introduce it, we describe commands for
individual filter types.  All filtering commands handle prefix
arguments in the same way:  A single <kbd>SPC u</kbd> prefix negates the
filter, so it removes lines selected by the filter.  A double prefix
adds the new filter condition to the one(s) already in place, so
filter elements are accumulated.

-   **<kbd>s t</kbd> (`org-agenda-filter-by-tag`):** Filter the agenda view with respect to a tag.  You are prompted for
    a tag selection letter; <kbd>SPC</kbd> means any tag at all.
    Pressing <kbd>TAB</kbd> at that prompt offers completion to select a
    tag, including any tags that do not have a selection character.  The
    command then hides all entries that do not contain or inherit this
    tag.  Pressing <kbd>+</kbd> or <kbd>-</kbd> at the prompt switches
    between filtering for and against the next tag.  To clear the
    filter, press <kbd>S</kbd>.

-   **<kbd>s c</kbd> (`org-agenda-filter-by-category`):** Filter by category of the line at point, and show only entries with
    this category.  When called with a prefix argument, hide all entries
    with the category at point.  To clear the filter, call this command
    again by pressing <kbd>s c</kbd>.

-   **<kbd>s r</kbd> (`org-agenda-filter-by-regexp`):** Filter the agenda view by a regular expression: only show agenda
    entries matching the regular expression the user entered.  To clear
    the filter, call the command again by pressing <kbd>s r</kbd>.

-   **<kbd>s e</kbd> (`org-agenda-filter-by-effort`):** Filter the agenda view with respect to effort estimates, so select
    tasks that take the right amount of time.  You first need to set up
    a list of efforts globally, for example
    
    ```emacs-lisp
    (setq org-global-properties
          '(("Effort_ALL". "0 0:10 0:30 1:00 2:00 3:00 4:00")))
    ```
    
    You can then filter for an effort by first typing an operator, one
    of <kbd>s c</kbd>, <kbd>&gt;</kbd> and <kbd>s r</kbd>, and then the
    one-digit index of an effort estimate in your array of allowed
    values, where <kbd>0</kbd> means the 10th value.  The filter then
    restricts to entries with effort smaller-or-equal, equal, or
    larger-or-equal than the selected value.  For application of the
    operator, entries without a defined effort are treated according to
    the value of `org-agenda-sort-noeffort-is-high`.  To clear the
    filter, press <kbd>S</kbd>.

-   **<kbd>s ^</kbd> (`org-agenda-filter-by-top-headline`):** Filter the current agenda view and only display items that fall
    under the same top-level headline as the current entry.  To clear
    the filter, call this command again by pressing <kbd>s ^</kbd>.

-   **<kbd>\ /</kbd> (`org-agenda-filter`):** This is the unified interface to four of the five filter methods
    described above.  At the prompt, specify different filter elements
    in a single string, with full completion support.  For example,
    
        +work-John+<0:10-/plot/
    
    selects entries with category `work` and effort estimates below 10
    minutes, and deselects entries with tag `John` or matching the
    regexp `plot` (see [Regular Expressions](19-miscellaneous.md#regular-expressions)).  You can leave `+` out if
    that does not lead to ambiguities.  The sequence of elements is
    arbitrary.  The filter syntax assumes that there is no overlap
    between categories and tags.  Otherwise, tags take priority.  If you
    reply to the prompt with the empty string, all filtering is removed.
    If a filter is specified, it replaces all current filters.  But if
    you call the command with a double prefix argument, or if you add an
    additional `+` (e.g., `++work`) to the front of the string, the new
    filter elements are added to the active ones.  A single prefix
    argument applies the entire filter in a negative sense.

-   **<kbd>S</kbd> (`org-agenda-filter-remove-all`):** Remove all filters in the current agenda view.


<a id="computed-tag-filtering"></a>

#### Computed tag filtering

If the variable `org-agenda-auto-exclude-function` is set to
a user-defined function, that function can select tags that should be
used as a tag filter when requested.  The function will be called with
lower-case versions of all tags represented in the current view.  The
function should return `"-tag"` if the filter should remove
entries with that tag, `"+tag"` if only entries with this tag should
be kept, or `nil` if that tag is irrelevant.  For example, let&rsquo;s say
you use a `Net` tag to identify tasks which need network access, an
`Errand` tag for errands in town, and a `Call` tag for making phone
calls.  You could auto-exclude these tags based on the availability of
the Internet, and outside of business hours, with something like this:

```emacs-lisp
(defun my-auto-exclude-fn (tag)
  (when (cond ((string= tag "net")
               (/= 0 (call-process "/sbin/ping" nil nil nil
                                   "-c1" "-q" "-t1" "mail.gnu.org")))
              ((member tag '("errand" "call"))
               (let ((hr (nth 2 (decode-time))))
                 (or (< hr 8) (> hr 21)))))
    (concat "-" tag)))

(setq org-agenda-auto-exclude-function #'my-auto-exclude-fn)
```

You can apply this self-adapting filter by using a triple prefix
argument to `org-agenda-filter`, i.e.&nbsp;press <kbd>SPC u SPC u SPC u \ /</kbd>,
or by pressing <kbd>RET</kbd> in `org-agenda-filter-by-tag`.


<a id="setting-limits-for-the-agenda"></a>

#### Setting limits for the agenda

Here is a list of options that you can set, either globally, or
locally in your custom agenda views (see [Custom Agenda Views](#custom-agenda-views)).

-   **`org-agenda-max-entries`:** Limit the number of entries.

-   **`org-agenda-max-effort`:** Limit the duration of accumulated efforts (as minutes).

-   **`org-agenda-max-todos`:** Limit the number of entries with TODO keywords.

-   **`org-agenda-max-tags`:** Limit the number of tagged entries.

When set to a positive integer, each option excludes entries from
other categories: for example, `(setq org-agenda-max-effort 100)`
limits the agenda to 100 minutes of effort and exclude any entry that
has no effort property.  If you want to include entries with no effort
property, use a negative value for `org-agenda-max-effort`.  One
useful setup is to use `org-agenda-max-entries` locally in a custom
command.  For example, this custom command displays the next five
entries with a `NEXT` TODO keyword.

```emacs-lisp
(setq org-agenda-custom-commands
      '(("n" todo "NEXT"
         ((org-agenda-max-entries 5)))))
```

Once you mark one of these five entries as DONE, rebuilding the agenda
will show the next five entries again, including the first entry that
was excluded so far.

You can also dynamically set temporary limits, which are lost when
rebuilding the agenda:

-   **<kbd>s s</kbd> (`org-agenda-limit-interactively`):** This prompts for the type of limit to apply and its value.


<a id="commands-in-the-agenda-buffer"></a>

## Commands in the Agenda Buffer

> **Doom:** This is where Doom differs most from stock Org.  Most
> single-letter keys have been rearranged to fit Evil, so do not rely on
> letters you find in other tutorials.  If you need one, put <kbd>\</kbd>
> before it: <kbd>\ d</kbd> runs the stock <kbd>d</kbd>.  This works for keys
> that consist of a single letter or sign.

Entries in the agenda buffer are linked back to the Org file or diary
file where they originate.  You are not allowed to edit the agenda
buffer itself, but commands are provided to show and jump to the
original entry location, and to edit the Org files &ldquo;remotely&rdquo; from the
agenda buffer.  In this way, all information is stored only once,
removing the risk that your agenda and note files may diverge.

Some commands can be executed with mouse clicks on agenda lines.  For
the other commands, point needs to be in the desired line.


<a id="motion-2"></a>

### Motion

-   **<kbd>j</kbd> (`org-agenda-next-line`):** Next line (same as <kbd>DOWN</kbd> and <kbd>C-n</kbd>).

-   **<kbd>k</kbd> (`org-agenda-previous-line`):** Previous line (same as <kbd>UP</kbd> and <kbd>C-p</kbd>).


<a id="view-go-to-org-file"></a>

### View/Go to Org file

-   **<kbd>C-SPC</kbd> or <kbd>mouse-3</kbd> (`org-agenda-show-and-scroll-up`):** Display the original location of the item in another window.
    With a prefix argument, make sure that drawers stay folded.

-   **<kbd>M-RET</kbd> (`org-agenda-recenter`):** Display original location and recenter that window.

-   **<kbd>TAB</kbd> or <kbd>mouse-2</kbd> (`org-agenda-goto`):** Go to the original location of the item in another window.

-   **<kbd>RET</kbd> (`org-agenda-switch-to`):** Go to the original location of the item and delete other windows.

-   **<kbd>g D f</kbd> (`org-agenda-follow-mode`):** Toggle Follow mode.  In Follow mode, as you move point through the
    agenda buffer, the other window always shows the corresponding
    location in the Org file.  The initial setting for this mode in new
    agenda buffers can be set with the variable
    `org-agenda-start-with-follow-mode`.

-   **<kbd>C-c C-x b</kbd> (`org-agenda-tree-to-indirect-buffer`):** Display the entire subtree of the current item in an indirect
    buffer.  With a numeric prefix argument N, go up to level N and then
    take that tree.  If N is negative, go up that many levels.  With
    a <kbd>SPC u</kbd> prefix, do not remove the previously used indirect
    buffer.

-   **<kbd>C-c C-o</kbd> (`org-agenda-open-link`):** Follow a link in the entry.  This offers a selection of any links in
    the text belonging to the referenced Org node.  If there is only one
    link, follow it without a selection prompt.


<a id="change-display"></a>

### Change display

-   **<kbd>A</kbd>:** Interactively select another agenda view and append it to the
    current view.

-   **<kbd>o</kbd>:** Delete other windows.

-   **<kbd>g D d</kbd> (`org-agenda-day-view`):** Switch to day view.  When switching to day view, this setting
    becomes the default for subsequent agenda refreshes.  A numeric
    prefix argument may be used to jump directly to a specific day of
    the year.  For example, <kbd>32 g D d</kbd> jumps to February 1st<sup><a id="fnr.96" class="footref" href="25-footnotes.md#fn.96" role="doc-backlink">96</a></sup>.  When
    setting day view, a year may be encoded in the prefix argument as
    well.  For example, <kbd>200712 g D d</kbd> jumps to January 12, 2007.
    If such a year specification has only one or two digits, it is
    expanded into one of the 30 next years or the last 69 years.

-   **<kbd>g D w</kbd> (`org-agenda-week-view`):** Switch to week view.  When switching week view, this setting becomes
    the default for subsequent agenda refreshes.  A numeric prefix
    argument may be used to jump directly to a specific day of the ISO
    week.  For example <kbd>9 g D w</kbd> to ISO week number 9.  When
    setting week view, a year may be encoded in the prefix argument as
    well.  For example, <kbd>200712 g D w</kbd> jumps to week 12 in 2007.
    If such a year specification has only one or two digits, it is
    expanded into one of the 30 next years or the last 69 years.

-   **<kbd>g D m</kbd> (`org-agenda-month-view`):** Switch to month view.  Because month views are slow to create, they
    do not become the default for subsequent agenda refreshes.
    A numeric prefix argument may be used to jump directly to a specific
    day of the month.  When setting month view, a year may be encoded in
    the prefix argument as well.  For example, <kbd>200712 g D m</kbd> jumps
    to December 2007.  If such a year specification has only one or two
    digits, it is expanded into one of the 30 next years or the last 69
    years.

-   **<kbd>g D y</kbd> (`org-agenda-year-view`):** Switch to year view.  Because year views are slow to create, they do
    not become the default for subsequent agenda refreshes.  A numeric
    prefix argument may be used to jump directly to a specific day of
    the year.

-   **<kbd>g D SPC</kbd> (`org-agenda-reset-view`):** Reset the current view to `org-agenda-span`.

-   **<kbd>]</kbd> (`org-agenda-later`):** Go forward in time to display the span following the current one.
    For example, if the display covers a week, switch to the following
    week.  With a prefix argument, repeat that many times.

-   **<kbd>[</kbd> (`org-agenda-earlier`):** Go backward in time to display earlier dates.

-   **<kbd>.</kbd> (`org-agenda-goto-today`):** Go to today.

-   **<kbd>g d</kbd> (`org-agenda-goto-date`):** Prompt for a date and go there.

-   **<kbd>c g</kbd> (`org-agenda-clock-goto`):** Go to the currently clocked-in task *in the agenda buffer*.

-   **<kbd>D</kbd> (`org-agenda-toggle-diary`):** Toggle the inclusion of diary entries.  See [Weekly/daily agenda](#weekly-daily-agenda).

-   **<kbd>g D l</kbd> or <kbd>g D L</kbd> or short <kbd>g D l</kbd> (`org-agenda-log-mode`):** Toggle Logbook mode.  In Logbook mode, entries that were marked as
    done while logging was on (see the variable `org-log-done`) are
    shown in the agenda, as are entries that have been clocked on that
    day.  You can configure the entry types that should be included in
    log mode using the variable `org-agenda-log-mode-items`.  When
    called with a <kbd>SPC u</kbd> prefix argument, show all possible
    logbook entries, including state changes.  When called with two
    prefix arguments <kbd>SPC u SPC u</kbd>, show only logging information,
    nothing else.  <kbd>g D L</kbd> is equivalent to <kbd>SPC u g D l</kbd>.

-   **<kbd>g D [</kbd> (`org-agenda-manipulate-query-add`):** Include inactive timestamps into the current view.  Only for
    weekly/daily agenda.

-   **<kbd>g D a</kbd> (`org-agenda-archives-mode`):** Toggle Archives mode.  In Archives mode, trees that are archived
    (see [Internal archiving](11-refiling-and-archiving.md#internal-archiving)) are also scanned when producing the
    agenda.  To exit archives mode, press <kbd>g D a</kbd> again.  The
    initial setting for this mode in new agenda buffers can be set with the
    variable `org-agenda-start-with-archives-mode`, which can be set
    with the same values as `org-agenda-archives-mode`.

-   **<kbd>g D A</kbd>:** Toggle Archives mode.  Include all archive files as well.

-   **<kbd>R</kbd> (`org-agenda-clockreport-mode`):** Toggle Clockreport mode.  In Clockreport mode, the daily/weekly
    agenda always shows a table with the clocked times for the time span
    and file scope covered by the current agenda view.  The initial
    setting for this mode in new agenda buffers can be set with the
    variable `org-agenda-start-with-clockreport-mode`.  By using a
    prefix argument when toggling this mode (i.e., <kbd>SPC u R</kbd>),
    the clock table does not show contributions from entries that are
    hidden by agenda filtering<sup><a id="fnr.97" class="footref" href="25-footnotes.md#fn.97" role="doc-backlink">97</a></sup>.  See also the variables
    `org-clock-report-include-clocking-task` and
    `org-agenda-clock-report-header`.

-   **<kbd>g D c</kbd>:** Show overlapping clock entries, clocking gaps, and other clocking
    problems in the current agenda range.  You can then visit clocking
    lines and fix them manually.  See the variable
    `org-agenda-clock-consistency-checks` for information on how to
    customize the definition of what constituted a clocking problem.  To
    return to normal agenda display, press <kbd>g D l</kbd> to exit Logbook
    mode.

-   **<kbd>g D E</kbd> (`org-agenda-entry-text-mode`):** Toggle entry text mode.  In entry text mode, a number of lines from
    the Org heading referenced by an agenda line are displayed below the
    line.  The maximum number of lines is given by the variable
    `org-agenda-entry-text-maxlines`.  Calling this command with a
    numeric prefix argument temporarily modifies that number to the
    prefix value.

-   **<kbd>g D G</kbd> (`org-agenda-toggle-time-grid`):** Toggle the time grid on and off.  See also the variables
    `org-agenda-use-time-grid` and `org-agenda-time-grid`.

-   **<kbd>g r</kbd> (`org-agenda-redo`), <kbd>g R</kbd>:** Recreate the agenda buffer, for example to reflect the changes after
    modification of the timestamps of items with <kbd>H</kbd> and
    <kbd>L</kbd>.  When the buffer is the global TODO list,
    a prefix argument is interpreted to create a selective list for
    a specific TODO keyword.

-   **<kbd>C-x C-s</kbd> (`org-save-all-org-buffers`):** Save all Org buffers in the current Emacs session, and also the
    locations of IDs.

-   **<kbd>C-c C-x C-c</kbd> (`org-agenda-columns`):** Invoke column view (see [Column View](09-properties-and-columns.md#column-view)) in the agenda buffer.  The
    column view format is taken from the entry at point, or, if there is
    no entry at point, from the first entry in the agenda view.  So
    whatever the format for that entry would be in the original buffer
    (taken from a property, from a `COLUMNS` keyword, or from the
    default variable `org-columns-default-format`) is used in the
    agenda.

-   **<kbd>C-c C-x &gt;</kbd> (`org-agenda-remove-restriction-lock`):** Remove the restriction lock on the agenda, if it is currently
    restricted to a file or subtree (see [Agenda Files](#agenda-files)).

-   **<kbd>M-k</kbd> (`org-agenda-drag-line-backward`):** Drag the line at point backward one line.  With a numeric prefix
    argument, drag backward by that many lines.
    
    Moving agenda lines does not persist after an agenda refresh and
    does not modify the contributing Org files.

-   **<kbd>M-j</kbd> (`org-agenda-drag-line-forward`):** Drag the line at point forward one line.  With a numeric prefix
    argument, drag forward by that many lines.


<a id="remote-editing"></a>

### Remote editing

-   **<kbd>0--9</kbd>:** Digit argument.

-   **<kbd>u</kbd> (`org-agenda-undo`):** Undo a change due to a remote editing command.  The change is undone
    both in the agenda buffer and in the remote buffer.

-   **<kbd>t</kbd> (`org-agenda-todo`):** Change the TODO state of the item, both in the agenda and in the
    original Org file.  A prefix argument is passed through to the
    `org-todo` command, so for example a <kbd>SPC u</kbd> prefix are will
    trigger taking a note to document the state change.

-   **<kbd>C-S-l</kbd> (`org-agenda-todo-nextset`):** Switch to the next set of TODO keywords.

-   **<kbd>C-S-h</kbd>, `org-agenda-todo-previousset`:** Switch to the previous set of TODO keywords.

-   **<kbd>d d</kbd> (`org-agenda-kill`):** Delete the current agenda item along with the entire subtree
    belonging to it in the original Org file.  If the text to be deleted
    remotely is longer than one line, the kill needs to be confirmed by
    the user.  See variable `org-agenda-confirm-kill`.

-   **<kbd>SPC m r</kbd> (`org-agenda-refile`):** Refile the entry at point.

-   **<kbd>C-c C-x C-a</kbd> or short <kbd>d a</kbd> (`org-agenda-archive-default-with-confirmation`):** Archive the subtree corresponding to the entry at point using the
    default archiving command set in `org-archive-default-command`.
    When using the <kbd>d a</kbd> key, confirmation is required.

-   **<kbd>C-c C-x a</kbd> (`org-agenda-toggle-archive-tag`):** Toggle the archive tag (see [Internal archiving](11-refiling-and-archiving.md#internal-archiving)) for the current
    headline.

-   **<kbd>C-c C-x A</kbd> (`org-agenda-archive-to-archive-sibling`):** Move the subtree corresponding to the current entry to its *archive
    sibling*.

-   **<kbd>d A</kbd> (`org-agenda-archive`):** Archive the subtree corresponding to the current headline.  This
    means the entry is moved to the configured archive location, most
    likely a different file.

-   **<kbd>g t</kbd> (`org-agenda-show-tags`):** Show all tags associated with the current item.  This is useful if
    you have turned off `org-agenda-show-inherited-tags`, but still want
    to see all tags of a headline occasionally.

-   **<kbd>c t</kbd> (`org-agenda-set-tags`):** Set tags for the current headline.  If there is an active region in
    the agenda, change a tag for all headings in the region.

-   **<kbd>SPC m p p</kbd> (`org-agenda-priority`):** Set the priority for the current item.  Org mode prompts for the
    priority character.  If you reply with <kbd>C-SPC</kbd>, the priority
    cookie is removed from the entry.

-   **<kbd>K</kbd> or <kbd>S-UP</kbd> (`org-agenda-priority-up`):** Increase the priority of the current item.  The priority is changed
    in the original buffer, but the agenda is not resorted.  Use the
    <kbd>g r</kbd> key for this.

-   **<kbd>J</kbd> or <kbd>S-DOWN</kbd> (`org-agenda-priority-down`):** Decrease the priority of the current item.

-   **<kbd>C-c C-x e</kbd> or short <kbd>c e</kbd> (`org-agenda-set-effort`):** Set the effort property for the current item.

-   **<kbd>C-c C-z</kbd> or short <kbd>a</kbd> (`org-agenda-add-note`):** Add a note to the entry.  This note is recorded, and then filed to
    the same location where state change notes are put.  Depending on
    `org-log-into-drawer`, this may be inside a drawer.

-   **<kbd>C-c C-a</kbd> (`org-attach`):** Dispatcher for all command related to attachments.

-   **<kbd>SPC m d s</kbd> (`org-agenda-schedule`):** Schedule this item.  With a prefix argument, remove the
    scheduling timestamp

-   **<kbd>SPC m d d</kbd> (`org-agenda-deadline`):** Set a deadline for this item.  With a prefix argument, remove the
    deadline.

-   **<kbd>L</kbd> (`org-agenda-do-date-later`):** Change the timestamp associated with the current line by one day
    into the future.  If the date is in the past, the first call to this
    command moves it to today.  With a numeric prefix argument, change
    it by that many days.  For example, <kbd>3 6 5 L</kbd> changes
    it by a year.  With a <kbd>SPC u</kbd> prefix, change the time by one
    hour.  If you immediately repeat the command, it will continue to
    change hours even without the prefix argument.  With a double
    <kbd>SPC u SPC u</kbd> prefix, do the same for changing minutes.  The
    stamp is changed in the original Org file, but the change is not
    directly reflected in the agenda buffer.  Use <kbd>g r</kbd> or
    <kbd>g R</kbd> to update the buffer.

-   **<kbd>H</kbd> (`org-agenda-do-date-earlier`):** Change the timestamp associated with the current line by one day
    into the past.

-   **<kbd>p</kbd> (`org-agenda-date-prompt`):** Change the timestamp associated with the current line.

-   **<kbd>I</kbd> (`org-agenda-clock-in`):** Start the clock on the current item.  If a clock is running already,
    it is stopped first.

-   **<kbd>O</kbd> (`org-agenda-clock-out`):** Stop the previously started clock.

-   **<kbd>X</kbd> (`org-agenda-clock-cancel`):** Cancel the currently running clock.

-   **<kbd>c g</kbd> (`org-agenda-clock-goto`):** Jump to the running clock in another window.

-   **<kbd>C</kbd> (`org-agenda-capture`):** Like `org-capture`, but use the date at point as the default date
    for the capture template.  See `org-capture-use-agenda-date` to make
    this the default behavior of `org-capture`.


<a id="bulk-remote-editing-selected-entries"></a>

### Bulk remote editing selected entries

-   **<kbd>m</kbd> (`org-agenda-bulk-toggle`):** Mark the entry at point for bulk action, or remove the mark.  If there is an active
    region in the agenda, mark the entries in the region.  With numeric
    prefix argument, mark that many successive entries.

-   **<kbd>*</kbd> (`org-agenda-bulk-mark-all`):** Mark all visible agenda entries for bulk action.

-   **<kbd>U</kbd> (`org-agenda-bulk-unmark-all`):** Unmark all marked entries for bulk action.

-   **<kbd>~</kbd> (`org-agenda-bulk-toggle-all`):** Toggle mark of every entry for bulk action.

-   **<kbd>%</kbd> (`org-agenda-bulk-mark-regexp`):** Mark entries matching a regular expression for bulk action.

-   **<kbd>x</kbd> (`org-agenda-bulk-action`):** Bulk action: act on all marked entries in the agenda.  This prompts
    for another key to select the action to be applied.  The prefix
    argument to <kbd>x</kbd> is passed through to the <kbd>s</kbd> and
    <kbd>d</kbd> commands, to bulk-remove these special timestamps.  By
    default, marks are removed after the bulk.  If you want them to
    persist, set `org-agenda-bulk-persistent-marks` to `t` or hit
    <kbd>k</kbd> at the prompt.
    -   **<kbd>k</kbd>:** Toggle persistent marks.
    
    -   **<kbd>$</kbd>:** Archive all selected entries.
    
    -   **<kbd>A</kbd>:** Archive entries by moving them to their respective archive
        siblings.
    
    -   **<kbd>t</kbd>:** Change TODO state.  This prompts for a single TODO keyword and
        changes the state of all selected entries, bypassing blocking and
        suppressing logging notes&mdash;but not timestamps.
    
    -   **<kbd>+</kbd>:** Add a tag to all selected entries.
    
    -   **<kbd>-</kbd>:** Remove a tag from all selected entries.
    
    -   **<kbd>s</kbd>:** Schedule all items to a new date.  To shift existing schedule
        dates by a fixed number of days, use something starting with
        double plus at the prompt, for example `++8d` or `++2w`.
    
    -   **<kbd>d</kbd>:** Set deadline to a specific date.
    
    -   **<kbd>r</kbd>:** Prompt for a single refile target and move all entries.  The
        entries are no longer in the agenda; refresh (<kbd>g R</kbd>) to
        bring them back.
    
    -   **<kbd>S</kbd>:** Reschedule randomly into the coming N days.  N is prompted for.
        With a prefix argument (<kbd>SPC u x S</kbd>), scatter only across
        weekdays.
    
    -   **<kbd>f</kbd>:** Apply a function<sup><a id="fnr.98" class="footref" href="25-footnotes.md#fn.98" role="doc-backlink">98</a></sup> to marked
        entries.  For example, the function below sets the `CATEGORY`
        property of the entries to `web`.
        
        ```emacs-lisp
        (defun set-category ()
          (interactive "P")
          (let ((marker (or (org-get-at-bol 'org-hd-marker)
                            (org-agenda-error))))
            (org-with-point-at marker
              (org-back-to-heading t)
              (org-set-property "CATEGORY" "web"))))
        ```


<a id="calendar-commands"></a>

### Calendar commands

-   **<kbd>g c</kbd> (`org-agenda-goto-calendar`):** Open the Emacs calendar and go to the date at point in the agenda.

-   **<kbd>\ c</kbd> in the calendar (`org-calendar-goto-agenda`):** When in the calendar, compute and show the Org agenda for the date
    at point.

-   **<kbd>i</kbd> (`org-agenda-diary-entry`):** Insert a new entry into the diary, using the date at point and (for
    block entries) the date at the mark.  This adds to the Emacs diary
    file<sup><a id="fnr.99" class="footref" href="25-footnotes.md#fn.99" role="doc-backlink">99</a></sup>, in a way similar to the
    stock <kbd>i</kbd> command in the calendar.  The diary file pops up in
    another window, where you can add the entry.
    
    If you configure `org-agenda-diary-file` to point to an Org file,
    Org creates entries in that file instead.  Most entries are stored
    in a date-based outline tree that will later make it easy to archive
    appointments from previous months/years.  The tree is built under an
    entry with a `DATE_TREE` property, or else with years as top-level
    entries.  Emacs prompts you for the entry text&mdash;if you specify it,
    the entry is created in `org-agenda-diary-file` without further
    interaction.  If you directly press <kbd>RET</kbd> at the prompt
    without typing text, the target file is shown in another window for
    you to finish the entry there.  See also the <kbd>C</kbd> command.

-   **<kbd>g m</kbd> (`org-agenda-phases-of-moon`):** Show the phases of the moon for the three months around current
    date.

-   **<kbd>g s</kbd> (`org-agenda-sunrise-sunset`):** Show sunrise and sunset times.  The geographical location must be
    set with calendar variables, see the documentation for the Emacs
    calendar.

-   **<kbd>g C</kbd> (`org-agenda-convert-date`):** Convert the date at point into many other cultural and historic
    calendars.

-   **<kbd>g h</kbd> (`org-agenda-holidays`):** Show holidays for three months around point date.


<a id="quit-and-exit"></a>

### Quit and exit

-   **<kbd>q</kbd> (`org-agenda-quit`):** Quit agenda, remove the agenda buffer.

-   **<kbd>Z Q</kbd> (`org-agenda-exit`):** Exit agenda, remove the agenda buffer and all buffers loaded by
    Emacs for the compilation of the agenda.  Buffers created by the
    user to visit Org files are not removed.


<a id="custom-agenda-views"></a>

## Custom Agenda Views

Custom agenda commands serve two purposes: to store and quickly access
frequently used TODO and tags searches, and to create special
composite agenda buffers.  Custom agenda commands are accessible
through the dispatcher (see [The Agenda Dispatcher](#the-agenda-dispatcher)), just like the
default commands.


<a id="storing-searches"></a>

### Storing searches

The first application of custom searches is the definition of keyboard
shortcuts for frequently used searches, either creating an agenda
buffer, or a sparse tree (the latter covering of course only the
current buffer).

Custom commands are configured in the variable
`org-agenda-custom-commands`.  You can customize this variable, for
example by pressing <kbd>C</kbd> from the agenda dispatcher (see [The Agenda Dispatcher](#the-agenda-dispatcher)).  You can also directly set it with Emacs Lisp in
the Emacs init file.  The following example contains all valid agenda
views:

```emacs-lisp
(setq org-agenda-custom-commands
      '(("x" agenda)
        ("y" agenda*)
        ("w" todo "WAITING")
        ("W" todo-tree "WAITING")
        ("u" tags "+boss-urgent")
        ("v" tags-todo "+boss-urgent")
        ("U" tags-tree "+boss-urgent")
        ("f" occur-tree "\\<FIXME\\>")
        ("h" . "HOME+Name tags searches") ;description for "h" prefix
        ("hl" tags "+home+Lisa")
        ("hp" tags "+home+Peter")
        ("hk" tags "+home+Kim")))
```

The initial string in each entry defines the keys you have to press
after the dispatcher command in order to access the command.  Usually
this is just a single character, but if you have many similar
commands, you can also define two-letter combinations where the first
character is the same in several combinations and serves as a prefix
key<sup><a id="fnr.100" class="footref" href="25-footnotes.md#fn.100" role="doc-backlink">100</a></sup>.  The second parameter
is the search type, followed by the string or regular expression to be
used for the matching.  The example above will therefore define:

-   **<kbd>x</kbd>:** as a global search for agenda entries planned<sup><a id="fnr.101" class="footref" href="25-footnotes.md#fn.101" role="doc-backlink">101</a></sup> this week/day.

-   **<kbd>y</kbd>:** as the same search, but only for entries with an hour specification
    like `[h]h:mm`&mdash;think of them as appointments.

-   **<kbd>w</kbd>:** as a global search for TODO entries with `WAITING` as the TODO
    keyword.

-   **<kbd>W</kbd>:** as the same search, but only in the current buffer and displaying
    the results as a sparse tree.

-   **<kbd>u</kbd>:** as a global tags search for headlines tagged `boss` but not
    `urgent`.

-   **<kbd>v</kbd>:** The same search, but limiting it to headlines that are also TODO
    items.

-   **<kbd>U</kbd>:** as the same search, but only in the current buffer and displaying
    the result as a sparse tree.

-   **<kbd>f</kbd>:** to create a sparse tree (again, current buffer only) with all
    entries containing the word `FIXME`.

-   **<kbd>h</kbd>:** as a prefix command for a `HOME` tags search where you have to press
    an additional key (<kbd>l</kbd>, <kbd>p</kbd> or <kbd>k</kbd>) to
    select a name (Lisa, Peter, or Kim) as additional tag to match.

Note that `*-tree` agenda views need to be called from an Org buffer
as they operate on the current buffer only.


<a id="block-agenda"></a>

### Block agenda

Another possibility is the construction of agenda views that comprise
the results of *several* commands, each of which creates a block in
the agenda buffer.  The available commands include `agenda` for the
daily or weekly agenda (as created with <kbd>a</kbd>), `alltodo` for
the global TODO list (as constructed with <kbd>t</kbd>), `stuck` for
the list of stuck projects (as obtained with <kbd>#</kbd>) and the
matching commands discussed above: `todo`, `tags`, and `tags-todo`.

Here are two examples:

```emacs-lisp
(setq org-agenda-custom-commands
      '(("h" "Agenda and Home-related tasks"
         ((agenda "")
          (tags-todo "home")
          (tags "garden")))
        ("o" "Agenda and Office-related tasks"
         ((agenda "")
          (tags-todo "work")
          (tags "office")))))
```

This defines <kbd>h</kbd> to create a multi-block view for stuff you
need to attend to at home.  The resulting agenda buffer contains your
agenda for the current week, all TODO items that carry the tag `home`,
and also all lines tagged with `garden`.  Finally, the command
<kbd>o</kbd> provides a similar view for office tasks.


<a id="setting-options-for-custom-commands"></a>

### Setting options for custom commands

Org mode contains a number of variables regulating agenda construction
and display.  The global variables define the behavior for all agenda
commands, including the custom commands.  However, if you want to
change some settings just for a single custom view, you can do so.
Setting options requires inserting a list of variable names and values
at the right spot in `org-agenda-custom-commands`.  For example:

```emacs-lisp
(setq org-agenda-custom-commands
      '(("w" todo "WAITING"
         ((org-agenda-sorting-strategy '(priority-down))
          (org-agenda-prefix-format "  Mixed: ")))
        ("U" tags-tree "+boss-urgent"
         ((org-fold-show-context-detail 'minimal)))
        ("N" search ""
         ((org-agenda-files '("~org/notes.org"))
          (org-agenda-text-search-extra-files nil)))))
```

Now the <kbd>w</kbd> command sorts the collected entries only by
priority, and the prefix format is modified to just say `Mixed:`
instead of giving the category of the entry.  The sparse tags tree of
<kbd>U</kbd> now turns out ultra-compact, because neither the headline
hierarchy above the match, nor the headline following the match are
shown.  The command <kbd>N</kbd> does a text search limited to only
a single file.

For command sets creating a block agenda, `org-agenda-custom-commands`
has two separate spots for setting options.  You can add options that
should be valid for just a single command in the set, and options that
should be valid for all commands in the set.  The former are just
added to the command entry; the latter must come after the list of
command entries.  Going back to the block agenda example (see [Block agenda](#block-agenda)), let&rsquo;s change the sorting strategy for the <kbd>h</kbd>
commands to `priority-down`, but let&rsquo;s sort the results for `garden`
tags query in the opposite order, `priority-up`.  This would look like
this:

```emacs-lisp
(setq org-agenda-custom-commands
      '(("h" "Agenda and Home-related tasks"
         ((agenda)
          (tags-todo "home")
          (tags "garden"
                ((org-agenda-sorting-strategy '(priority-up)))))
         ((org-agenda-sorting-strategy '(priority-down))))
        ("o" "Agenda and Office-related tasks"
         ((agenda)
          (tags-todo "work")
          (tags "office")))))
```

As you see, the values and parentheses setting is a little complex.
When in doubt, use the customize interface to set this variable&mdash;it
fully supports its structure.  Just one caveat: when setting options
in this interface, the *values* are just Lisp expressions.  So if the
value is a string, you need to add the double-quotes around the value
yourself.

To control whether an agenda command should be accessible from
a specific context, you can customize
`org-agenda-custom-commands-contexts`.  Let&rsquo;s say for example that you
have an agenda command <kbd>o</kbd> displaying a view that you only
need when reading emails.  Then you would configure this option like
this:

```emacs-lisp
(setq org-agenda-custom-commands-contexts
      '(("o" (in-mode . "message-mode"))))
```

You can also tell that the command key <kbd>o</kbd> should refer to
another command key <kbd>r</kbd>.  In that case, add this command key
like this:

```emacs-lisp
(setq org-agenda-custom-commands-contexts
      '(("o" "r" (in-mode . "message-mode"))))
```

See the docstring of the variable for more information.


<a id="exporting-agenda-views"></a>

## Exporting Agenda Views

If you are away from your computer, it can be very useful to have a
printed version of some agenda views to carry around.  Org mode can
export custom agenda views as plain text, HTML<sup><a id="fnr.102" class="footref" href="25-footnotes.md#fn.102" role="doc-backlink">102</a></sup>,
Postscript, PDF<sup><a id="fnr.103" class="footref" href="25-footnotes.md#fn.103" role="doc-backlink">103</a></sup>, and iCalendar files.  If you
want to do this only occasionally, use the following command:

-   **<kbd>C-x C-w</kbd> (`org-agenda-write`):** Write the agenda view to a file.

If you need to export certain agenda views frequently, you can
associate any custom agenda command with a list of output file
names<sup><a id="fnr.104" class="footref" href="25-footnotes.md#fn.104" role="doc-backlink">104</a></sup>.  Here is an
example that first defines custom commands for the agenda and the
global TODO list, together with a number of files to which to export
them.  Then we define two block agenda commands and specify file names
for them as well.  File names can be relative to the current working
directory, or absolute.

```emacs-lisp
(setq org-agenda-custom-commands
      '(("X" agenda "" nil ("agenda.html" "agenda.ps"))
        ("Y" alltodo "" nil ("todo.html" "todo.txt" "todo.ps"))
        ("h" "Agenda and Home-related tasks"
         ((agenda "")
          (tags-todo "home")
          (tags "garden"))
         nil
         ("~/views/home.html"))
        ("o" "Agenda and Office-related tasks"
         ((agenda)
          (tags-todo "work")
          (tags "office"))
         nil
         ("~/views/office.ps" "~/calendars/office.ics"))))
```

The extension of the file name determines the type of export.  If it
is `.html`, Org mode uses the htmlize package to convert the buffer to
HTML and save it to this file name.  If the extension is `.ps`,
`ps-print-buffer-with-faces` is used to produce Postscript output.  If
the extension is `.ics`, iCalendar export is run export over all files
that were used to construct the agenda, and limit the export to
entries listed in the agenda.  Any other extension produces a plain
ASCII file.

The export files are *not* created when you use one of those
commands interactively because this might use too much overhead.
Instead, there is a special command to produce *all* specified
files in one step:

-   **<kbd>SPC n a e</kbd> (`org-store-agenda-views`):** Export all agenda views that have export file names associated with
    them.

You can use the options section of the custom agenda commands to also
set options for the export commands.  For example:

```emacs-lisp
(setq org-agenda-custom-commands
      '(("X" agenda ""
         ((ps-number-of-columns 2)
          (ps-landscape-mode t)
          (org-agenda-prefix-format " [ ] ")
          (org-agenda-with-colors nil)
          (org-agenda-remove-tags t))
         ("theagenda.ps"))))
```

This command sets two options for the Postscript exporter, to make it
print in two columns in landscape format&mdash;the resulting page can be
cut in two and then used in a paper agenda.  The remaining settings
modify the agenda prefix to omit category and scheduling information,
and instead include a checkbox to check off items.  We also remove the
tags to make the lines compact, and we do not want to use colors for
the black-and-white printer.  Settings specified in
`org-agenda-exporter-settings` also apply, e.g.,

```emacs-lisp
(setq org-agenda-exporter-settings
      '((ps-number-of-columns 2)
        (ps-landscape-mode t)
        (org-agenda-add-entry-text-maxlines 5)
        (htmlize-output-type 'css)))
```

but the settings in `org-agenda-custom-commands` take precedence.

From the command line you may also use:

```shell
emacs -eval (org-batch-store-agenda-views) -kill
```

or, if you need to modify some parameters<sup><a id="fnr.105" class="footref" href="25-footnotes.md#fn.105" role="doc-backlink">105</a></sup>

```shell
emacs -eval '(org-batch-store-agenda-views                      \
              org-agenda-span (quote month)                     \
              org-agenda-start-day "2007-11-01"                 \
              org-agenda-include-diary nil                      \
              org-agenda-files (quote ("~/org/project.org")))'  \
      -kill
```

which creates the agenda views restricted to the file
`~/org/project.org`, without diary entries and with a 30-day extent.

You can also extract agenda information in a way that allows further
processing by other programs.  See [Extracting Agenda Information](20-hacking.md#extracting-agenda-information), for
more information.


<a id="using-column-view-in-the-agenda"></a>

## Using Column View in the Agenda

Column view (see [Column View](09-properties-and-columns.md#column-view)) is normally used to view and edit
properties embedded in the hierarchical structure of an Org file.  It
can be quite useful to use column view also from the agenda, where
entries are collected by certain criteria.

-   **<kbd>C-c C-x C-c</kbd> (`org-agenda-columns`):** Turn on column view in the agenda.

To understand how to use this properly, it is important to realize
that the entries in the agenda are no longer in their proper outline
environment.  This causes the following issues:

1.  Org needs to make a decision which columns format to use.  Since
    the entries in the agenda are collected from different files, and
    different files may have different columns formats, this is a
    non-trivial problem.  Org first checks if
    `org-overriding-columns-format` is currently set, and if so, takes
    the format from there.  You should set this variable only in the
    *local settings section* of a custom agenda command (see [Custom Agenda Views](#custom-agenda-views)) to make it valid for that specific agenda view.  If
    no such binding exists, it checks, in sequence,
    `org-columns-default-format-for-agenda`, the format associated with
    the first item in the agenda (through a property or a `#+COLUMNS`
    setting in that buffer) and finally `org-columns-default-format`.

2.  If any of the columns has a summary type defined (see [Column attributes](09-properties-and-columns.md#column-attributes)), turning on column view in the agenda visits all
    relevant agenda files and make sure that the computations of this
    property are up-to-date.  This is also true for the special
    `CLOCKSUM` property.  Org then sums the values displayed in the
    agenda.  In the daily/weekly agenda, the sums cover a single day;
    in all other views they cover the entire block.
    
    It is important to realize that the agenda may show the same entry
    *twice*&mdash;for example as scheduled and as a deadline&mdash;and it may
    show two entries from the same hierarchy (for example a *parent*
    and its *child*).  In these cases, the summation in the agenda
    leads to incorrect results because some values count double.

3.  When the column view in the agenda shows the `CLOCKSUM` property,
    that is always the entire clocked time for this item.  So even in
    the daily/weekly agenda, the clocksum listed in column view may
    originate from times outside the current view.  This has the
    advantage that you can compare these values with a column listing
    the planned total effort for a task&mdash;one of the major
    applications for column view in the agenda.  If you want
    information about clocked time in the displayed period use clock
    table mode (press <kbd>R</kbd> in the agenda).

4.  When the column view in the agenda shows the `CLOCKSUM_T` property,
    that is always today&rsquo;s clocked time for this item.  So even in the
    weekly agenda, the clocksum listed in column view only originates
    from today.  This lets you compare the time you spent on a task for
    today, with the time already spent&mdash;via `CLOCKSUM`&mdash;and with
    the planned total effort for it.

---

[← Capture and Attachments](12-capture-and-attachments.md) · [Contents](README.md) · [Markup for Rich Contents →](14-markup-for-rich-contents.md)
