<a id="todo-items"></a>

# TODO Items

Org mode does not maintain TODO lists as separate documents<sup><a id="fnr.33" class="footref" href="25-footnotes.md#fn.33" role="doc-backlink">33</a></sup>.  Instead, TODO items are an
integral part of the notes file, because TODO items usually come up
while taking notes!  With Org mode, simply mark any entry in a tree as
being a TODO item.  In this way, information is not duplicated, and
the entire context from which the TODO item emerged is always present.

Of course, this technique for managing TODO items scatters them
throughout your notes file.  Org mode compensates for this by
providing methods to give you an overview of all the things that you
have to do.


<a id="basic-todo-functionality"></a>

## Basic TODO Functionality

> **Doom:** Doom&rsquo;s keywords have access keys, so <kbd>SPC m t</kbd> shows
> a menu: <kbd>SPC m t t</kbd> is `TODO`, <kbd>SPC m t d</kbd> is `DONE`.
> <kbd>RET</kbd> on a TODO headline switches directly between open and done.

Any headline becomes a TODO item when it starts with the word `TODO`,
for example:

    *** TODO Write letter to Sam Fortune

The most important commands to work with TODO entries are:

-   **<kbd>SPC m t</kbd> (`org-todo`):** Rotate the TODO state of the current item among
    
    ```
    ,-> (unmarked) -> TODO -> DONE --.
    '--------------------------------'
    ```
    
    If TODO keywords have fast access keys (see [Fast access to TODO states](#fast-access-to-todo-states)), prompt for a TODO keyword through the fast selection
    interface; this is the default behavior when
    `org-use-fast-todo-selection` is non-`nil`.
    
    The same state changing can also be done &ldquo;remotely&rdquo; from the agenda
    buffer with the <kbd>t</kbd> command key (see [Commands in the Agenda Buffer](13-agenda-views.md#commands-in-the-agenda-buffer)).

-   **<kbd>C-S-l</kbd> <kbd>C-S-h</kbd>:** Select the following/preceding TODO state, similar to cycling.
    Useful mostly if more than two TODO states are possible (see
    [Extended Use of TODO Keywords](#extended-use-of-todo-keywords)).  See also [Packages that conflict with Org mode](19-miscellaneous.md#packages-that-conflict-with-org-mode) for a discussion of the interaction with
    shift-selection.  See also the variable
    `org-treat-S-cursor-todo-selection-as-state-change`.

-   **<kbd>SPC m s s t</kbd> (`org-show-todo-tree`):** View TODO items in a *sparse tree* (see [Sparse Trees](04-document-structure.md#sparse-trees)).  Folds the
    entire buffer, but shows all TODO items&mdash;with a not-DONE state&mdash;and
    the headings hierarchy above them.  With a prefix argument, or by
    using <kbd>SPC m s s T</kbd>, search for a specific TODO.  You are
    prompted for the keyword, and you can also give a list of keywords
    like `KWD1|KWD2|...` to list entries that match any one of these
    keywords.  With a numeric prefix argument N, show the tree for the
    Nth keyword in the variable `org-todo-keywords`.  With two prefix
    arguments, find all TODO states, both un-done and done.

-   **<kbd>SPC n a t</kbd> (`org-todo-list`):** Show the global TODO list.  Collects the TODO items (with not-DONE
    states) from all agenda files (see [Agenda Views](13-agenda-views.md#agenda-views)) into a single
    buffer.  The new buffer is in Org Agenda mode, which provides
    commands to examine and manipulate the TODO entries from the new
    buffer (see [Commands in the Agenda Buffer](13-agenda-views.md#commands-in-the-agenda-buffer)).  See [The global TODO list](13-agenda-views.md#the-global-todo-list) for more information.

-   **<kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup> (`org-insert-todo-heading`):** Insert a new TODO entry below the current one.

Changing a TODO state can also trigger tag changes.  See the docstring
of the option `org-todo-state-tags-triggers` for details.


<a id="extended-use-of-todo-keywords"></a>

## Extended Use of TODO Keywords

> **Doom:** By default you have these keywords.  The letter in
> parentheses is the key you press after <kbd>SPC m t</kbd>:
> 
> -   open: `TODO(t)`, `PROJ(p)`, `LOOP(r)`, `STRT(s)`, `WAIT(w)`, `HOLD(h)`,
>     `IDEA(i)`; closed: `DONE(d)`, `KILL(k)`
> -   open: `[ ](T)`, `[-](S)`, `[?](W)`; closed: `[X](D)`
> -   closed: `OKAY(o)`, `YES(y)`, `NO(n)`
> 
> Setting `org-todo-keywords` replaces all of them.

By default, marked TODO entries have one of only two states: TODO and
DONE.  Org mode allows you to classify TODO items in more complex ways
with *TODO keywords* (stored in `org-todo-keywords`).  With special
setup, the TODO keyword system can work differently in different
files.

Note that *tags* are another way to classify headlines in general and
TODO items in particular (see [Tags](08-tags.md#tags)).


<a id="todo-keywords-as-workflow-states"></a>

### TODO keywords as workflow states

You can use TODO keywords to indicate different, possibly *sequential*
states in the process of working on an item, for example<sup><a id="fnr.34" class="footref" href="25-footnotes.md#fn.34" role="doc-backlink">34</a></sup>:

```emacs-lisp
(setq org-todo-keywords
      '((sequence "TODO" "FEEDBACK" "VERIFY" "|" "DONE" "DELEGATED")))
```

The vertical bar separates the TODO keywords (states that *need
action*) from the DONE states (which need *no further action*).  If
you do not provide the separator bar, the last state is used as the
DONE state.

With this setup, the command <kbd>SPC m t</kbd> cycles an entry from
`TODO` to `FEEDBACK`, then to `VERIFY`, and finally to `DONE` and
`DELEGATED`.  You may also use a numeric prefix argument to quickly
select a specific state.  For example <kbd>3 SPC m t</kbd> changes
the state immediately to `VERIFY`.  Or you can use <kbd>C-S-l</kbd>
and <kbd>C-S-h</kbd> to go forward and backward through the states.
If you define many keywords, you can use in-buffer completion (see
[Completion](19-miscellaneous.md#completion)) or a special one-key selection scheme (see [Fast access to TODO states](#fast-access-to-todo-states)) to insert these words into the buffer.
Changing a TODO state can be logged with a timestamp; see [Tracking TODO state changes](#tracking-todo-state-changes) for more information.


<a id="todo-keywords-as-types"></a>

### TODO keywords as types

The second possibility is to use TODO keywords to indicate different
*types* of action items.  For example, you might want to indicate that
items are for &ldquo;work&rdquo; or &ldquo;home&rdquo;.  Or, when you work with several people
on a single project, you might want to assign action items directly to
persons, by using their names as TODO keywords.  This type of
functionality is actually much better served by using tags (see
[Tags](08-tags.md#tags)), so the TODO implementation is kept just for backward
compatibility.

Using TODO types, it would be set up like this:

```emacs-lisp
(setq org-todo-keywords '((type "Fred" "Sara" "Lucy" "|" "DONE")))
```

In this case, different keywords do not indicate states, but rather
different types.  So the normal workflow would be to assign a task to
a person, and later to mark it DONE.  Org mode supports this style by
adapting the working of the command <kbd>SPC m t</kbd><sup><a id="fnr.35" class="footref" href="25-footnotes.md#fn.35" role="doc-backlink">35</a></sup>.  When
used several times in succession, it still cycles through all names,
in order to first select the right type for a task.  But when you
return to the item after some time and execute <kbd>SPC m t</kbd>
again, it will switch from any name directly to `DONE`.  Use prefix
arguments or completion to quickly select a specific name.  You can
also review the items of a specific TODO type in a sparse tree by
using a numeric prefix to <kbd>SPC m s s t</kbd>.  For example, to see all
things Lucy has to do, you would use <kbd>3 SPC m s s t</kbd>.  To
collect Lucy&rsquo;s items from all agenda files into a single buffer, you
would use the numeric prefix argument as well when creating the global
TODO list: <kbd>3 SPC n a t</kbd>.


<a id="multiple-keyword-sets-in-one-file"></a>

### Multiple keyword sets in one file

Sometimes you may want to use different sets of TODO keywords in
parallel.  For example, you may want to have the basic TODO/DONE, but
also a workflow for bug fixing, and a separate state indicating that
an item has been canceled&mdash;so it is not DONE, but also does not
require action.  Your setup would then look like this:

```emacs-lisp
(setq org-todo-keywords
      '((sequence "TODO" "|" "DONE")
        (sequence "REPORT" "BUG" "KNOWNCAUSE" "|" "FIXED")
        (sequence "|" "CANCELED")))
```

The keywords should all be different, this helps Org mode keep track
of which subsequence should be used for a given entry.  In this setup,
<kbd>SPC m t</kbd> only operates within a sub-sequence, so it switches
from `DONE` to (nothing) to `TODO`, and from `FIXED` to (nothing) to
`REPORT`.  Therefore, you need a mechanism to initially select the
correct sequence.  In addition to typing a keyword or using completion
(see [Completion](19-miscellaneous.md#completion)), you may also apply the following commands:

-   **<kbd>SPC u SPC u SPC m t</kbd>, <kbd>C-S-RIGHT</kbd>, <kbd>C-S-LEFT</kbd>:** These keys jump from one TODO sub-sequence to the next.  In the
    above example, <kbd>SPC u SPC u SPC m t</kbd> or <kbd>C-S-RIGHT</kbd>
    would jump from `TODO` or `DONE` to `REPORT`, and any of the words
    in the second row to `CANCELED`.  Note that the Control+Shift
    binding conflicts with shift-selection (see [Packages that conflict with Org mode](19-miscellaneous.md#packages-that-conflict-with-org-mode)).

-   **<kbd>C-S-l</kbd>, <kbd>C-S-h</kbd>:** <kbd>C-S-h</kbd> and <kbd>C-S-l</kbd> walk through *all* keywords
    from all sub-sequences, so for example <kbd>C-S-l</kbd> would
    switch from `DONE` to `REPORT` in the example above.  For
    a discussion of the interaction with shift-selection, see [Packages that conflict with Org mode](19-miscellaneous.md#packages-that-conflict-with-org-mode).


<a id="fast-access-to-todo-states"></a>

### Fast access to TODO states

If you would like to quickly change an entry to an arbitrary TODO
state instead of cycling through the states, you can set up keys for
single-letter access to the states.  This is done by adding the
selection character after each keyword, in parentheses<sup><a id="fnr.36" class="footref" href="25-footnotes.md#fn.36" role="doc-backlink">36</a></sup>.  For example:

```emacs-lisp
(setq org-todo-keywords
      '((sequence "TODO(t)" "|" "DONE(d)")
        (sequence "REPORT(r)" "BUG(b)" "KNOWNCAUSE(k)" "|" "FIXED(f)")
        (sequence "|" "CANCELED(c)")))
```

If you then press <kbd>SPC m t</kbd> followed by the selection key,
the entry is switched to this state.  <kbd>SPC</kbd> can be used to
remove any TODO keyword from an entry.


<a id="setting-up-keywords-for-individual-files"></a>

### Setting up keywords for individual files

It can be very useful to use different aspects of the TODO mechanism
in different files.  For file-local settings, you need to add special
lines to the file which set the keywords and interpretation for that
file only.  For example, to set one of the two examples discussed
above, you need one of the following lines, starting in column zero
anywhere in the file:

    #+TODO: TODO FEEDBACK VERIFY | DONE CANCELED

You may also write `#+SEQ_TODO` to be explicit about the
interpretation, but it means the same as `#+TODO`, or

    #+TYP_TODO: Fred Sara Lucy Mike | DONE

A setup for using several sets in parallel would be:

```
#+TODO: TODO(t) | DONE(d)
#+TODO: REPORT(r) BUG(b) KNOWNCAUSE(k) | FIXED(f)
#+TODO: | CANCELED(c)
```

To make sure you are using the correct keyword, type `#+` into the
buffer and then use <kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup> to complete it (see [Completion](19-miscellaneous.md#completion)).

Remember that the keywords after the vertical bar&mdash;or the last
keyword if no bar is there&mdash;must always mean that the item is DONE,
although you may use a different word.  After changing one of these
lines, use <kbd>C-c C-c</kbd> with point still in the line to make the
changes known to Org mode<sup><a id="fnr.37" class="footref" href="25-footnotes.md#fn.37" role="doc-backlink">37</a></sup>.


<a id="faces-for-todo-keywords"></a>

### Faces for TODO keywords

Org mode highlights TODO keywords with special faces: `org-todo` for
keywords indicating that an item still has to be acted upon, and
`org-done` for keywords indicating that an item is finished.  If you
are using more than two different states, you might want to use
special faces for some of them.  This can be done using the variable
`org-todo-keyword-faces`.  For example:

```emacs-lisp
(setq org-todo-keyword-faces
      '(("TODO" . org-warning) ("STARTED" . "yellow")
        ("CANCELED" . (:foreground "blue" :weight bold))))
```

While using a list with face properties as shown for `CANCELED`
*should* work, this does not always seem to be the case.  If
necessary, define a special face and use that.  A string is
interpreted as a color.  The variable `org-faces-easy-properties`
determines if that color is interpreted as a foreground or
a background color.


<a id="todo-dependencies"></a>

### TODO dependencies

> **Doom:** `org-enforce-todo-dependencies` is already on: you cannot
> mark a parent as DONE while it has open children.  This is also a common
> reason why <kbd>SPC m t d</kbd> seems to do nothing.

The structure of Org files&mdash;hierarchy and lists&mdash;makes it easy to
define TODO dependencies.  Usually, a parent TODO task should not be
marked as done until all TODO subtasks, or children tasks, are marked
as done.  Sometimes there is a logical sequence to (sub)tasks, so that
one subtask cannot be acted upon before all siblings above it have
been marked as done.  If you customize the variable
`org-enforce-todo-dependencies`, Org blocks entries from changing
state to DONE while they have TODO children that are not DONE.
Furthermore, if an entry has a property `ORDERED`, each of its TODO
children is blocked until all earlier siblings are marked as done.
Here is an example:

```
* TODO Blocked until (two) is done
** DONE one
** TODO two

* Parent
:PROPERTIES:
:ORDERED:  t
:END:
** TODO a
** TODO b, needs to wait for (a)
** TODO c, needs to wait for (a) and (b)
```

You can ensure an entry is never blocked by using the `NOBLOCKING`
property (see [Properties and Columns](09-properties-and-columns.md#properties-and-columns)):

```
* This entry is never blocked
:PROPERTIES:
:NOBLOCKING: t
:END:
```

-   **<kbd>C-c C-x o</kbd> (`org-toggle-ordered-property`):** Toggle the `ORDERED` property of the current entry.  A property is
    used for this behavior because this should be local to the current
    entry, not inherited from entries above like a tag (see [Tags](08-tags.md#tags)).
    However, if you would like to *track* the value of this property
    with a tag for better visibility, customize the variable
    `org-track-ordered-property-with-tag`.

-   **<kbd>SPC u SPC u SPC u SPC m t</kbd>:** Change TODO state, regardless of any state blocking.

If you set the variable `org-agenda-dim-blocked-tasks`, TODO entries
that cannot be marked as done because of unmarked children are shown
in a dimmed font or even made invisible in agenda views (see [Agenda Views](13-agenda-views.md#agenda-views)).

You can also block changes of TODO states by using checkboxes (see
[Checkboxes](#checkboxes)).  If you set the variable
`org-enforce-todo-checkbox-dependencies`, an entry that has unchecked
checkboxes is blocked from switching to DONE.

If you need more complex dependency structures, for example
dependencies between entries in different trees or files, check out
the module `org-depend.el` in the `org-contrib` repository.


<a id="progress-logging"></a>

## Progress Logging

To record a timestamp and a note when changing a TODO state, call the
command `org-todo` with a prefix argument.

-   **<kbd>SPC u SPC m t</kbd> (`org-todo`):** Prompt for a note and record the time of the TODO state change.
    The note is inserted as a list item below the headline, but can also
    be placed into a drawer, see [Tracking TODO state changes](#tracking-todo-state-changes).

If you want to be more systematic, Org mode can automatically record a
timestamp and optionally a note when you mark a TODO item as DONE, or
even each time you change the state of a TODO item.  This system is
highly configurable, settings can be on a per-keyword basis and can be
localized to a file or even a subtree.  For information on how to
clock working time for a task, see [Clocking Work Time](10-dates-and-times.md#clocking-work-time).


<a id="closing-items"></a>

### Closing items

The most basic automatic logging is to keep track of *when* a certain
TODO item was marked as done.  This can be achieved with<sup><a id="fnr.38" class="footref" href="25-footnotes.md#fn.38" role="doc-backlink">38</a></sup>

```emacs-lisp
(setq org-log-done 'time)
```

Then each time you turn an entry from a TODO (not-done) state into any
of the DONE states, a line `CLOSED: [timestamp]` is inserted just
after the headline.  If you turn the entry back into a TODO item
through further state cycling, that line is removed again.  If you
turn the entry back to a non-TODO state (by pressing <kbd>SPC m t SPC</kbd>, for example), that line is also removed, unless you set
`org-closed-keep-when-no-todo` to non-`nil`.  If you want to record a
note along with the timestamp, use<sup><a id="fnr.39" class="footref" href="25-footnotes.md#fn.39" role="doc-backlink">39</a></sup>

```emacs-lisp
(setq org-log-done 'note)
```

You are then prompted for a note, and that note is stored below the
entry with a `Closing Note` heading.


<a id="tracking-todo-state-changes"></a>

### Tracking TODO state changes

You might want to automatically keep track of when a state change
occurred and maybe take a note about this change.  You can either
record just a timestamp, or a time-stamped note.  These records are
inserted after the headline as an itemized list, the newest first<sup><a id="fnr.40" class="footref" href="25-footnotes.md#fn.40" role="doc-backlink">40</a></sup>.  When taking a lot
of notes, you might want to get the notes out of the way into a drawer
(see [Drawers](04-document-structure.md#drawers)).  Customize the variable `org-log-into-drawer` to
get this behavior&mdash;the recommended drawer for this is called
`LOGBOOK`<sup><a id="fnr.41" class="footref" href="25-footnotes.md#fn.41" role="doc-backlink">41</a></sup>.  You can also overrule
the setting of this variable for a subtree by setting a
`LOG_INTO_DRAWER` property.

Since it is normally too much to record a note for every state, Org
mode expects configuration on a per-keyword basis for this.  This is
achieved by adding special markers `!` (for a timestamp) or `@` (for
a note with timestamp) in parentheses after each keyword.  For
example, with the setting

```emacs-lisp
(setq org-todo-keywords
      '((sequence "TODO(t)" "WAIT(w@/!)" "|" "DONE(d!)" "CANCELED(c@)")))
```

You not only define global TODO keywords and fast access keys, but
also request that a time is recorded when the entry is set to `DONE`,
and that a note is recorded when switching to `WAIT` or
`CANCELED`<sup><a id="fnr.42" class="footref" href="25-footnotes.md#fn.42" role="doc-backlink">42</a></sup>.  The setting for `WAIT` is even more special: the
`!` after the slash means that in addition to the note taken when
entering the state, a timestamp should be recorded when *leaving* the
`WAIT` state, if and only if the *target* state does not configure
logging for entering it.  So it has no effect when switching from
`WAIT` to `DONE`, because `DONE` is configured to record only a
timestamp.  But when switching from `WAIT` back to `TODO`, the `/!` in
the `WAIT` setting now triggers a timestamp even though `TODO` has no
logging configured.

You can use the exact same syntax for setting logging preferences local
to a buffer:

    #+TODO: TODO(t) WAIT(w@/!) | DONE(d!) CANCELED(c@)

To record a timestamp without a note for TODO keywords configured with
`@`, just type <kbd>C-c C-c</kbd> to enter a blank note when prompted.

In order to define logging settings that are local to a subtree or
a single item, define a `LOGGING` property in this entry.  Any
non-empty `LOGGING` property resets all logging settings to `nil`.
You may then turn on logging for this specific tree using `STARTUP`
keywords like `lognotedone` or `logrepeat`, as well as adding state
specific settings like `TODO(!)`.  For example:

```
* TODO Log each state with only a time
  :PROPERTIES:
  :LOGGING: TODO(!) WAIT(!) DONE(!) CANCELED(!)
  :END:
* TODO Only log when switching to WAIT, and when repeating
  :PROPERTIES:
  :LOGGING: WAIT(@) logrepeat
  :END:
* TODO No logging at all
  :PROPERTIES:
  :LOGGING: nil
  :END:
```


<a id="tracking-your-habits"></a>

### Tracking your habits

> **Doom:** The habits module is not loaded by default.  Add
> `(after! org (add-to-list 'org-modules 'org-habit))` to `config.el` and
> restart Emacs.  In the agenda, <kbd>\</kbd> runs the next key with its stock
> meaning, hence <kbd>\ K</kbd> below.

Org has the ability to track the consistency of a special category of
TODO, called &ldquo;habits.&rdquo;  To use habits, you have to enable the `habit`
module by customizing the variable `org-modules`.

A habit has the following properties:

1.  The habit is a TODO item, with a TODO keyword representing an open
    state.

2.  The property `STYLE` is set to the value `habit` (see [Properties and Columns](09-properties-and-columns.md#properties-and-columns)).

3.  The TODO has a scheduled date, usually with a `.+` style repeat
    interval.  A `++` style may be appropriate for habits with time
    constraints, e.g., must be done on specific days of week (`++1w`),
    or a `+` style for an unusual habit that can have a backlog, e.g.,
    weekly reports.  See [Repeated tasks](10-dates-and-times.md#repeated-tasks) for more details about repeat
    intervals.

4.  The TODO may also have minimum and maximum ranges specified by
    using the syntax `.+2d/3d`, which says that you want to do the task
    at least every three days, but, at most, every two days.

5.  State logging for the DONE state is enabled (see [Tracking TODO state changes](#tracking-todo-state-changes)), in order for historical data to be represented in
    the consistency graph.  If it is not enabled it is not an error,
    but the consistency graphs are largely meaningless.

To give you an idea of what the above rules look like in action, here&rsquo;s an
actual habit with some history:

```
** TODO Shave
   SCHEDULED: <2009-10-17 Sat .+2d/4d>
   :PROPERTIES:
   :STYLE:    habit
   :LAST_REPEAT: [2009-10-19 Mon 00:36]
   :END:
   - State "DONE"       from "TODO"       [2009-10-15 Thu]
   - State "DONE"       from "TODO"       [2009-10-12 Mon]
   - State "DONE"       from "TODO"       [2009-10-10 Sat]
   - State "DONE"       from "TODO"       [2009-10-04 Sun]
   - State "DONE"       from "TODO"       [2009-10-02 Fri]
   - State "DONE"       from "TODO"       [2009-09-29 Tue]
   - State "DONE"       from "TODO"       [2009-09-25 Fri]
   - State "DONE"       from "TODO"       [2009-09-19 Sat]
   - State "DONE"       from "TODO"       [2009-09-16 Wed]
   - State "DONE"       from "TODO"       [2009-09-12 Sat]
```

What this habit says is: I want to shave, at most, every 2 days&mdash;given
by the `SCHEDULED` date and repeat interval&mdash;and at least every
4 days.  If today is the 15th, then the habit first appears in the
agenda (see [Agenda Views](13-agenda-views.md#agenda-views)) on Oct 17, after the minimum of 2 days has
elapsed, and will appear overdue on Oct 19, after four days have
elapsed.

What&rsquo;s really useful about habits is that they are displayed along
with a consistency graph, to show how consistent you&rsquo;ve been at
getting that task done in the past.  This graph shows every day that
the task was done over the past three weeks, with colors for each day.
The colors used are:

-   **Blue:** If the task was not to be done yet on that day.
-   **Green:** If the task could have been done on that day.
-   **Yellow:** If the task was going to be overdue the next day.
-   **Red:** If the task was overdue on that day.

In addition to coloring each day, the day is also marked with an
asterisk if the task was actually done that day, and an exclamation
mark to show where the current day falls in the graph.

There are several configuration variables that can be used to change
the way habits are displayed in the agenda.

-   **`org-habit-graph-column`:** The buffer column at which the consistency graph should be drawn.
    This overwrites any text in that column, so it is a good idea to
    keep your habits&rsquo; titles brief and to the point.

-   **`org-habit-preceding-days`:** The amount of history, in days before today, to appear in
    consistency graphs.

-   **`org-habit-following-days`:** The number of days after today that appear in consistency graphs.

-   **`org-habit-show-habits-only-for-today`:** If non-`nil`, only show habits in today&rsquo;s agenda view.  The default
    value is `t`.  Pressing <kbd>SPC u \ K</kbd> in the agenda toggles this
    variable.

Lastly, pressing <kbd>\ K</kbd> in the agenda buffer causes habits to
temporarily be disabled and do not appear at all.  Press <kbd>\ K</kbd>
again to bring them back.  They are also subject to tag filtering, if
you have habits which should only be done in certain contexts, for
example.


<a id="priorities"></a>

## Priorities

> **Doom:** <kbd>SPC m p u</kbd> and <kbd>SPC m p d</kbd> raise and lower the
> priority from anywhere in the entry; <kbd>C-S-k</kbd> and <kbd>C-S-j</kbd>
> need point on the headline.

If you use Org mode extensively, you may end up with enough TODO items
that it starts to make sense to prioritize them.  Prioritizing can be
done by placing a *priority cookie* into the headline of a TODO item
right after the TODO keyword, like this:

    *** TODO [#A] Write letter to Sam Fortune

By default, Org mode supports three priorities: `A`, `B`, and `C`.
`A` is the highest priority.  An entry without a cookie is treated as
if it had priority `B`.  Priorities make a difference only
for sorting in the agenda (see [Weekly/daily agenda](13-agenda-views.md#weekly-daily-agenda)).  Outside the
agenda, they have no inherent meaning to Org mode.  The cookies are
displayed with the face defined by the variable `org-priority-faces`,
which can be customized.

You can also use numeric values for priorities, such as

    *** TODO [#1] Write letter to Sam Fortune

When using numeric priorities, you need to set `org-priority-highest`,
`org-priority-lowest` and `org-priority-default` to integers, which
must all be a non-negative integer between 0 and 64, inclusive.

Priorities can be attached to any heading; they do not need to be
TODO items.

-   **<kbd>SPC m p p</kbd> (`org-priority`):** Set the priority of the current headline.  The command prompts for
    a priority character `A`, `B` or `C`.  When you press <kbd>SPC</kbd>
    instead, the priority cookie, if one is set, is removed from the
    headline.  The priorities can also be changed &ldquo;remotely&rdquo; from the
    agenda buffer with the <kbd>SPC m p p</kbd> command (see [Commands in the Agenda Buffer](13-agenda-views.md#commands-in-the-agenda-buffer)).

-   **<kbd>C-S-k</kbd> (`org-priority-up`); <kbd>C-S-j</kbd> (`org-priority-down`):** Increase/decrease the priority of the current headline<sup><a id="fnr.43" class="footref" href="25-footnotes.md#fn.43" role="doc-backlink">43</a></sup>.  Note that
    these keys are also used to modify timestamps (see [Creating Timestamps](10-dates-and-times.md#creating-timestamps)).  See also [Packages that conflict with Org mode](19-miscellaneous.md#packages-that-conflict-with-org-mode)
    for a discussion of the interaction with shift-selection.

You can change the range of allowed priorities by setting the
variables `org-priority-highest`, `org-priority-lowest`, and
`org-priority-default`.  Valid priority values are single uppercase
Latin alphabetical characters A-Z, and non-negative integers in between 0
and 64, inclusive.  For an individual buffer, you may set these values
(highest, lowest, default) like this (please make sure that the
highest priority is earlier in the alphabet than the lowest priority):

    #+PRIORITIES: A C B

Or, using numeric values:

    #+PRIORITIES: 1 10 5


<a id="breaking-down-tasks-into-subtasks"></a>

## Breaking Down Tasks into Subtasks

It is often advisable to break down large tasks into smaller,
manageable subtasks.  You can do this by creating an outline tree
below a TODO item, with detailed subtasks on the tree<sup><a id="fnr.44" class="footref" href="25-footnotes.md#fn.44" role="doc-backlink">44</a></sup>.  To keep an overview of the
fraction of subtasks that have already been marked as done, insert
either `[/]` or `[%]` anywhere in the headline.  These cookies are
updated each time the TODO status of a child changes, or when pressing
<kbd>C-c C-c</kbd> on the cookie.  For example:

```
* Organize Party [33%]
** TODO Call people [1/2]
*** TODO Peter
*** DONE Sarah
** TODO Buy food
** DONE Talk to neighbor
```

If a heading has both checkboxes and TODO children below it, the
meaning of the statistics cookie becomes ambiguous.  Set the property
`COOKIE_DATA` to either `checkbox` or `todo` to resolve this issue.

If you would like to have the statistics cookie count any TODO entries
in the subtree (not just direct children), configure the variable
`org-hierarchical-todo-statistics`.  To do this for a single subtree,
include the word `recursive` into the value of the `COOKIE_DATA`
property.

```
* Parent capturing statistics [2/20]
  :PROPERTIES:
  :COOKIE_DATA: todo recursive
  :END:
```

If you would like a TODO entry to automatically change to DONE when
all children are done, you can use the following setup:

```emacs-lisp
(defun org-summary-todo (n-done n-not-done)
  "Switch entry to DONE when all subentries are done, to TODO otherwise."
  (let (org-log-done org-todo-log-states)   ; turn off logging
    (org-todo (if (= n-not-done 0) "DONE" "TODO"))))

(add-hook 'org-after-todo-statistics-hook #'org-summary-todo)
```

Another possibility is the use of checkboxes to identify (a hierarchy
of) subtasks (see [Checkboxes](#checkboxes)).


<a id="checkboxes"></a>

## Checkboxes

> **Doom:** <kbd>RET</kbd> toggles the checkbox at point.

Every item in a plain list<sup><a id="fnr.45" class="footref" href="25-footnotes.md#fn.45" role="doc-backlink">45</a></sup> (see [Plain Lists](04-document-structure.md#plain-lists)) can be made into
a checkbox by starting it with the string `[ ]`.  This feature is
similar to TODO items (see [TODO Items](#todo-items)), but is more lightweight.
Checkboxes are not included in the global TODO list, so they are
often great to split a task into a number of simple steps.  Or you can
use them in a shopping list.

Here is an example of a checkbox list.

```
* TODO Organize party [2/4]
  - [-] call people [1/3]
    - [ ] Peter
    - [X] Sarah
    - [ ] Sam
  - [X] order food
  - [ ] think about what music to play
  - [X] talk to the neighbors
```

The `[2/4]` and `[1/3]` in the first and second line are cookies
indicating how many of the checkboxes present in this entry have been checked
off, and the total number of checkboxes present.  This can give you an
idea of how many checkboxes remain, even without opening a folded
entry.  The cookies can be placed into a headline or into (the first
line of) a plain list item.  Each cookie covers checkboxes of direct
children structurally below the headline/item on which the cookie
appears<sup><a id="fnr.46" class="footref" href="25-footnotes.md#fn.46" role="doc-backlink">46</a></sup>.  You have to insert the
cookie yourself by typing either `[/]` or `[%]`.  With `[/]` you get
an `n out of m` result, as in the examples above.  With `[%]` you get
information about the percentage of checkboxes checked (in the above
example, this would be `[50%]` and `[33%]`, respectively).  In a
headline, a cookie can count either checkboxes below the heading or
TODO states of children, and it displays whatever was changed last.
Set the property `COOKIE_DATA` to either `checkbox` or `todo` to
resolve this issue.

If the current heading has an `ORDERED` property, checkboxes must
be checked off in sequence, and an error is thrown if you try to check
off a box while there are unchecked boxes above it.

A checkbox can be in one of the three states:

1.  not checked `[ ]`
2.  partially checked `[-]`
3.  checked `[X]`

Checkboxes work hierarchically, so if a checkbox item has children
that are checkboxes, toggling one of the children checkboxes makes the
parent checkbox reflect if none, some, or all of the children are
checked.

If all child checkboxes are not checked, the parent checkbox is also not checked.

```
- [ ] call people
  - [ ] Peter
  - [ ] Sarah
```

If some but not all child checkboxes are checked, the parent checkbox is partially checked.

```
- [-] call people
  - [X] Peter
  - [ ] Sarah
```

If all child checkboxes are checked, the parent checkbox is also checked.

```
- [X] call people
  - [X] Peter
  - [X] Sarah
```

The following commands work with checkboxes:

-   **<kbd>C-c C-c</kbd> (`org-toggle-checkbox`):** Toggle checkbox status or&mdash;with prefix argument&mdash;checkbox presence
    at point.  With a single prefix argument, add an empty checkbox or
    remove the current one<sup><a id="fnr.47" class="footref" href="25-footnotes.md#fn.47" role="doc-backlink">47</a></sup>.  With a double prefix argument, set it to `[-]`, which is
    considered to be an intermediate state.

-   **<kbd>SPC m x</kbd> (`org-toggle-checkbox`):** Toggle checkbox status or&mdash;with prefix argument&mdash;checkbox presence
    at point.  With double prefix argument, set it to `[-]`, which is
    considered to be an intermediate state.
    -   If there is an active region, toggle the first checkbox in the
        region and set all remaining boxes to the same status as the
        first.  With a prefix argument, add or remove the checkbox for all
        items in the region.
    
    -   If point is in a headline, toggle checkboxes in the region between
        this headline and the next&mdash;so *not* the entire subtree.
    
    -   If there is no active region, just toggle the checkbox at point.

-   **<kbd>C-c C-x C-r</kbd> (`org-toggle-radio-button`):** Toggle checkbox status by using the checkbox of the item at point as
    a radio button: when the checkbox is turned on, all other checkboxes
    on the same level will be turned off.  With a universal prefix
    argument, toggle the presence of the checkbox.  With a double prefix
    argument, set it to `[-]`.
    
    <kbd>C-c C-c</kbd> can be told to consider checkboxes as radio buttons by
    setting `#+ATTR_ORG: :radio t` right before the list or by calling
    <kbd>M-x org-list-checkbox-radio-mode</kbd> to activate this minor mode.

-   **<kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup> (`org-insert-todo-heading`):** Insert a new item with a checkbox.  This works only if point is
    already in a plain list item (see [Plain Lists](04-document-structure.md#plain-lists)).

-   **<kbd>C-c C-x o</kbd> (`org-toggle-ordered-property`):** Toggle the `ORDERED` property of the entry, to toggle if checkboxes
    must be checked off in sequence.  A property is used for this
    behavior because this should be local to the current entry, not
    inherited like a tag.  However, if you would like to *track* the
    value of this property with a tag for better visibility, customize
    `org-track-ordered-property-with-tag`.

-   **<kbd>SPC m #</kbd> (`org-update-statistics-cookies`):** Update the statistics cookie in the current outline entry.  When
    called with a <kbd>SPC u</kbd> prefix, update the entire file.
    Checkbox statistic cookies are updated automatically if you toggle
    checkboxes with <kbd>C-c C-c</kbd> and make new ones with
    <kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup>.  TODO statistics cookies update when changing
    TODO states.  If you delete boxes/entries or add/change them by
    hand, use this command to get things back into sync.

---

[← Hyperlinks](06-hyperlinks.md) · [Contents](README.md) · [Tags →](08-tags.md)
