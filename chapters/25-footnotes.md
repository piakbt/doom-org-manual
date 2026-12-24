# Footnotes

<sup><a id="fn.1" href="04-document-structure.md#fnr.1">1</a></sup> See the variables `org-special-ctrl-a/e`, `org-special-ctrl-k`,
and `org-ctrl-k-protect-subtree` to configure special behavior of
<kbd>0</kbd> and <kbd>$</kbd> in headlines.  Note
also that clocking only works with headings indented less than 30
stars.

<sup><a id="fn.2" href="04-document-structure.md#fnr.2">2</a></sup> See, however, the
option `org-cycle-emulate-tab`.

<sup><a id="fn.3" href="04-document-structure.md#fnr.3">3</a></sup> The indirect buffer contains the entire buffer, but is narrowed
to the current tree.  Editing the indirect buffer also changes the
original buffer, but without affecting visibility in that buffer.  For
more information about indirect buffers, see [GNU Emacs Manual](https://www.gnu.org/software/emacs/manual/html_node/emacs/Indirect-Buffers.html).

<sup><a id="fn.4" href="04-document-structure.md#fnr.4">4</a></sup> When
`org-agenda-inhibit-startup` is non-`nil`, Org does not honor the
default visibility state when first opening a file for the agenda (see
[Speeding Up Your Agendas](20-hacking.md#speeding-up-your-agendas)).

<sup><a id="fn.5" href="04-document-structure.md#fnr.5">5</a></sup> See
also the variable `org-fold-show-context-detail` to decide how much context
is shown around each match.

<sup><a id="fn.6" href="04-document-structure.md#fnr.6">6</a></sup> This depends on the option
`org-remove-highlights-with-change`.

<sup><a id="fn.7" href="04-document-structure.md#fnr.7">7</a></sup> When using `*` as a bullet, lines must be indented so that they
are not interpreted as headlines.  Also, when you are hiding leading
stars to get a clean outline view, plain list items starting with
a star may be hard to distinguish from true headlines.  In short: even
though `*` is supported, it may be better to not use it for plain list
items.

<sup><a id="fn.8" href="04-document-structure.md#fnr.8">8</a></sup> You can filter out any of them by
configuring `org-plain-list-ordered-item-terminator`.

<sup><a id="fn.9" href="04-document-structure.md#fnr.9">9</a></sup> You can also get `a.`, `A.`, `a)` and `A)` by configuring
`org-list-allow-alphabetical`, which Doom does.  To minimize confusion with normal
text, those are limited to one character only.  Beyond that limit,
bullets automatically become numbers.

<sup><a id="fn.10" href="04-document-structure.md#fnr.10">10</a></sup> If there&rsquo;s a checkbox in the item, the cookie must be put
*before* the checkbox.  If you have activated alphabetical lists, you
can also use counters like `[@b]`.

<sup><a id="fn.11" href="04-document-structure.md#fnr.11">11</a></sup> If you want to cycle around
items that way, you may customize `org-list-use-circular-motion`.

<sup><a id="fn.12" href="04-document-structure.md#fnr.12">12</a></sup> See
`org-list-use-circular-motion` for a cyclic behavior.

<sup><a id="fn.13" href="04-document-structure.md#fnr.13">13</a></sup> In some terminals, <kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup> does not arrive.  Use
<kbd class="i" title="Insert state">C-x C-o</kbd><sup>i</sup> instead.

<sup><a id="fn.14" href="05-tables.md#fnr.14">14</a></sup> To insert a vertical bar into a
table field, use `\vert` or, inside a word `abc\vert{}def`.

<sup><a id="fn.15" href="05-tables.md#fnr.15">15</a></sup> Org understands references typed by the user as `B4`, but it
does not use this syntax when offering a formula for editing.  You can
customize this behavior using the variable
`org-table-use-standard-references`.

<sup><a id="fn.16" href="05-tables.md#fnr.16">16</a></sup> The computation time scales as O(N^2) because table
FOO is parsed for each field to be copied.

<sup><a id="fn.17" href="05-tables.md#fnr.17">17</a></sup> The file `constants.el` can supply the values of constants in
two different unit systems, `SI` and `cgs`.  Which one is used depends
on the value of the variable `constants-unit-system`.  You can use the
`STARTUP` options `constSI` and `constcgs` to set this value for the
current buffer.

<sup><a id="fn.18" href="05-tables.md#fnr.18">18</a></sup> `format` is similar to `printf` in `C` and other languages, but
can handle arbitrary-precision integers and other Elisp objects.
Consult [Formatting Strings](https://www.gnu.org/software/emacs/manual/html_node/elisp/Formatting-Strings.html) and the docstring of
`format` for details.

<sup><a id="fn.19" href="05-tables.md#fnr.19">19</a></sup> Such names must start with
an alphabetic character and use only alphanumeric/underscore
characters.

<sup><a id="fn.20" href="06-hyperlinks.md#fnr.20">20</a></sup> Plain URIs are recognized only for a well-defined set of
schemes.  See [External Links](06-hyperlinks.md#external-links).  Unlike URI syntax, they cannot contain
parenthesis or white spaces, either.  URIs within angle brackets have
no such limitation.

<sup><a id="fn.21" href="06-hyperlinks.md#fnr.21">21</a></sup> More accurately, the
precise behavior depends on how point arrived there&mdash;see
[Invisible Text](https://www.gnu.org/software/emacs/manual/html_node/elisp/Invisible-Text.html).

<sup><a id="fn.22" href="06-hyperlinks.md#fnr.22">22</a></sup> To insert a link targeting a headline, in-buffer completion
can be used.  Just type a star followed by a few optional letters into
the buffer and press <kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup>.  All headlines in the current
buffer are offered as completions.

<sup><a id="fn.23" href="06-hyperlinks.md#fnr.23">23</a></sup> When targeting a `NAME` keyword,
the `CAPTION` keyword is mandatory in order to get proper numbering
(see [Captions](14-markup-for-rich-contents.md#captions)).

<sup><a id="fn.24" href="06-hyperlinks.md#fnr.24">24</a></sup> You can run `M-x shortdoc-display-group` to list all known
documentation groups.

<sup><a id="fn.25" href="06-hyperlinks.md#fnr.25">25</a></sup> The actual behavior of the search depends on the value of the
variable `org-link-search-must-match-exact-headline`.  If its value is
`nil`, then a fuzzy text search is done.  If it is `t`, then only the
exact headline is matched, ignoring spaces and statistic cookies.  If
the value is `query-to-create`, then an exact headline is searched; if
it is not found, then the user is queried to create it.

<sup><a id="fn.26" href="06-hyperlinks.md#fnr.26">26</a></sup> The `org-id` library must first be
loaded, either through `org-customize`, by enabling `id` in
`org-modules`, or by adding `(require 'org-id)` in your Emacs init
file.

<sup><a id="fn.27" href="06-hyperlinks.md#fnr.27">27</a></sup> Also,
`org-link-context-for-files` and `org-id-link-use-context` should be
both enabled (which they are, by default).

<sup><a id="fn.28" href="06-hyperlinks.md#fnr.28">28</a></sup> Note that you do not have to use this command to insert
a link.  Links in Org are plain text, and you can type or paste them
straight into the buffer.  By using this command, the links are
automatically enclosed in double brackets, and you will be asked for
the optional descriptive text.

<sup><a id="fn.29" href="06-hyperlinks.md#fnr.29">29</a></sup> After insertion of a stored link, the link will be removed
from the list of stored links.  To keep it in the list for later use,
use a triple <kbd>SPC u</kbd> prefix argument to <kbd>SPC m l l</kbd>, or
configure the option `org-link-keep-stored-after-insertion`.

<sup><a id="fn.30" href="06-hyperlinks.md#fnr.30">30</a></sup> This works if
a function has been defined in the `:complete` property of a link
in `org-link-parameters`.

<sup><a id="fn.31" href="06-hyperlinks.md#fnr.31">31</a></sup> See
the variable `org-link-use-indirect-buffer-for-internals`.

<sup><a id="fn.32" href="06-hyperlinks.md#fnr.32">32</a></sup> For backward
compatibility, line numbers can also follow a single colon.

<sup><a id="fn.33" href="07-todo-items.md#fnr.33">33</a></sup> Of
course, you can make a document that contains only long lists of TODO
items, but this is not required.

<sup><a id="fn.34" href="07-todo-items.md#fnr.34">34</a></sup> Changing
the variable `org-todo-keywords` only becomes effective after
restarting Org mode in a buffer.

<sup><a id="fn.35" href="07-todo-items.md#fnr.35">35</a></sup> This is
also true for the <kbd>t</kbd> command in the agenda buffer.

<sup><a id="fn.36" href="07-todo-items.md#fnr.36">36</a></sup> All
characters are allowed except `@`, `^` and `!`, which have a special
meaning here.

<sup><a id="fn.37" href="07-todo-items.md#fnr.37">37</a></sup> Org mode parses these lines only when
Org mode is activated after visiting a file. <kbd>C-c C-c</kbd> with
point in a line starting with `#+` is simply restarting Org mode for
the current buffer.

<sup><a id="fn.38" href="07-todo-items.md#fnr.38">38</a></sup> The
corresponding in-buffer setting is: `#+STARTUP: logdone`.

<sup><a id="fn.39" href="07-todo-items.md#fnr.39">39</a></sup> The corresponding in-buffer
setting is: `#+STARTUP: lognotedone`.

<sup><a id="fn.40" href="07-todo-items.md#fnr.40">40</a></sup> See the variable `org-log-states-order-reversed`.

<sup><a id="fn.41" href="07-todo-items.md#fnr.41">41</a></sup> Note that the `LOGBOOK` drawer is unfolded when
pressing <kbd>C-SPC</kbd> in the agenda to show an entry&mdash;use
<kbd>SPC u C-SPC</kbd> to keep it folded here.

<sup><a id="fn.42" href="07-todo-items.md#fnr.42">42</a></sup> It is possible that Org mode records two timestamps when you
are using both `org-log-done` and state change logging.  However, it
never prompts for two notes: if you have configured both, the state
change recording note takes precedence and cancel the closing note.

<sup><a id="fn.43" href="07-todo-items.md#fnr.43">43</a></sup> See also
the option `org-priority-start-cycle-with-default`.

<sup><a id="fn.44" href="07-todo-items.md#fnr.44">44</a></sup> To keep
subtasks out of the global TODO list, see the option
`org-agenda-todo-list-sublevels`.

<sup><a id="fn.45" href="07-todo-items.md#fnr.45">45</a></sup> Except for description lists.  But you can allow it
by modifying `org-list-automatic-rules` accordingly.

<sup><a id="fn.46" href="07-todo-items.md#fnr.46">46</a></sup> Set the variable `org-checkbox-hierarchical-statistics`
if you want such cookies to count all checkboxes below the cookie, not
just those belonging to direct children.

<sup><a id="fn.47" href="07-todo-items.md#fnr.47">47</a></sup> <kbd>SPC u C-c C-c</kbd> on the *first*
item of a list with no checkbox adds checkboxes to the rest of the
list.

<sup><a id="fn.48" href="08-tags.md#fnr.48">48</a></sup> As with all
these in-buffer settings, pressing <kbd>C-c C-c</kbd> activates any
changes in the line.

<sup><a id="fn.49" href="08-tags.md#fnr.49">49</a></sup> To extend this default list to all tags used in all
agenda files (see [Agenda Views](13-agenda-views.md#agenda-views)), customize the variable
`org-complete-tags-always-offer-all-agenda-tags`.

<sup><a id="fn.50" href="08-tags.md#fnr.50">50</a></sup> Keys are automatically
assigned to tags that have no configured keys.

<sup><a id="fn.51" href="09-properties-and-columns.md#fnr.51">51</a></sup> For both `TIMESTAMP` and `TIMESTAMP_IA`: the word &ldquo;first&rdquo;
refers to the first occurrence in the entry, not the earliest in time;
the prefix `CLOCK:` at the beginning of a clock entry is considered a
keyword in this context; and timestamps inside property drawers are
ignored.

<sup><a id="fn.52" href="09-properties-and-columns.md#fnr.52">52</a></sup> If
more than column definition is requested for the same property, only
the first definition will trigger writing to the property drawer.
For example, `%EFFORT{mean} %EFFORT(Sum){:}` will write the mean
value of `EFFORT` property; not the sum.  If the first column
definition does not have summary type (`%EFFORT %EFFORT{mean}`),
nothing will be written to the property drawer

<sup><a id="fn.53" href="09-properties-and-columns.md#fnr.53">53</a></sup> An age can be defined as a duration, using units defined in
`org-duration-units`, e.g., `3d 1h`.  If any value in the column is as
such, the summary is also expressed as a duration.

<sup><a id="fn.54" href="09-properties-and-columns.md#fnr.54">54</a></sup> Please note that the `COLUMNS` definition must be
on a single line; it is wrapped here only because of formatting
constraints.

<sup><a id="fn.55" href="09-properties-and-columns.md#fnr.55">55</a></sup> Contributed packages are not part of Emacs, but
are distributed with the main distribution of Org&mdash;visit
<https://orgmode.org>.

<sup><a id="fn.56" href="10-dates-and-times.md#fnr.56">56</a></sup> The Org date format is inspired by the standard ISO 8601
date/time format.  To use an alternative format, see [Custom time format](10-dates-and-times.md#custom-time-format).  The day name is optional when you type the date yourself.
However, any date inserted or modified by Org adds that day name, for
reading convenience.

<sup><a id="fn.57" href="10-dates-and-times.md#fnr.57">57</a></sup> When working with the standard diary expression functions, you
need to be very careful with the order of the arguments.  That order
depends evilly on the variable `calendar-date-style`.  For example, to
specify a date December 1, 2005, the call might look like
`(diary-date 12 1 2005)` or `(diary-date 1 12 2005)` or `(diary-date
2005 12 1)`, depending on the settings.  This has been the source of
much confusion.  Org mode users can resort to special versions of
these functions, namely `org-date`, `org-anniversary`, `org-cyclic`, and
`org-block`.  These work just like the corresponding `diary-`
functions, but with stable ISO order of arguments (year, month, day)
wherever applicable, independent of the value of
`calendar-date-style`.

<sup><a id="fn.58" href="10-dates-and-times.md#fnr.58">58</a></sup> See the variable `org-read-date-prefer-future`.  You may set
that variable to the symbol `time` to even make a time before now
shift the date to tomorrow.

<sup><a id="fn.59" href="10-dates-and-times.md#fnr.59">59</a></sup> If you
do not need/want the calendar, configure the variable
`org-popup-calendar-for-date-prompt`.

<sup><a id="fn.60" href="10-dates-and-times.md#fnr.60">60</a></sup> You can also use the calendar command <kbd>.</kbd> to jump to
today&rsquo;s date, but if you are inserting an hour specification for your
timestamp, <kbd>.</kbd> will then insert a dot after the hour.  By contrast,
<kbd>C-.</kbd> will always jump to today&rsquo;s date.

<sup><a id="fn.61" href="10-dates-and-times.md#fnr.61">61</a></sup> If you find this distracting,
turn off the display with `org-read-date-display-live`.

<sup><a id="fn.62" href="10-dates-and-times.md#fnr.62">62</a></sup> It will still be listed on that date after it has been marked
as done.  If you do not like this, set the variable
`org-agenda-skip-scheduled-if-done`.

<sup><a id="fn.63" href="10-dates-and-times.md#fnr.63">63</a></sup> The `SCHEDULED` and `DEADLINE` dates are inserted on the line
right below the headline.  Do not put any text between this line and
the headline.

<sup><a id="fn.64" href="10-dates-and-times.md#fnr.64">64</a></sup> Note the corresponding `STARTUP` options
`logredeadline`, `lognoteredeadline`, and `nologredeadline`.

<sup><a id="fn.65" href="10-dates-and-times.md#fnr.65">65</a></sup> Note the corresponding `STARTUP` options
`logreschedule`, `lognotereschedule`, and `nologreschedule`.

<sup><a id="fn.66" href="10-dates-and-times.md#fnr.66">66</a></sup> Org does not repeat inactive timestamps, however.  See
[Timestamps](10-dates-and-times.md#timestamps).

<sup><a id="fn.67" href="10-dates-and-times.md#fnr.67">67</a></sup> In fact, the target
state is taken from, in this sequence, the `REPEAT_TO_STATE` property,
the variable `org-todo-repeat-to-state` if it is a string, the
previous TODO state if `org-todo-repeat-to-state` is `t`, or the first
state of the TODO state sequence.

<sup><a id="fn.68" href="10-dates-and-times.md#fnr.68">68</a></sup> You can change this using the option `org-log-repeat`, or the
`STARTUP` options `logrepeat`, `lognoterepeat`, and `nologrepeat`.
With `lognoterepeat`, you will also be prompted for a note.

<sup><a id="fn.69" href="10-dates-and-times.md#fnr.69">69</a></sup> Clocking only works if all headings are indented with less
than 30 stars.  This is a hard-coded limitation of `lmax` in
`org-clock-sum`.

<sup><a id="fn.70" href="10-dates-and-times.md#fnr.70">70</a></sup> To resume the clock under the assumption that you have
worked on this task while outside Emacs, use `(setq org-clock-persist
t)`.

<sup><a id="fn.71" href="10-dates-and-times.md#fnr.71">71</a></sup> To add
an effort estimate &ldquo;on the fly&rdquo;, hook a function doing this to
`org-clock-in-prepare-hook`.

<sup><a id="fn.72" href="10-dates-and-times.md#fnr.72">72</a></sup> The last reset of the task is recorded by the
`LAST_REPEAT` property.

<sup><a id="fn.73" href="10-dates-and-times.md#fnr.73">73</a></sup> See also the variable
`org-clock-mode-line-total`.

<sup><a id="fn.74" href="10-dates-and-times.md#fnr.74">74</a></sup> The corresponding in-buffer setting is: `#+STARTUP:
  lognoteclock-out`.

<sup><a id="fn.75" href="10-dates-and-times.md#fnr.75">75</a></sup> When using `:step`, `untilnow` starts from the beginning of
2003, not the beginning of time.

<sup><a id="fn.76" href="10-dates-and-times.md#fnr.76">76</a></sup> Language terms can be set through the variable
`org-clock-clocktable-language-setup`.

<sup><a id="fn.77" href="10-dates-and-times.md#fnr.77">77</a></sup> Note that all
parameters must be specified in a single line&mdash;the line is broken
here only to fit it into the manual.

<sup><a id="fn.78" href="10-dates-and-times.md#fnr.78">78</a></sup> On computers using macOS, idleness is based on actual user
idleness, not just Emacs&rsquo;s idle time.  For X11, you can install a
utility program `x11idle.c`, available in the `org-contrib/`
repository, or install the xprintidle package and set it to the
variable `org-clock-x11idle-program-name` if you are running Debian,
to get the same general treatment of idleness.  On other systems, idle
time refers to Emacs idle time only.

<sup><a id="fn.79" href="10-dates-and-times.md#fnr.79">79</a></sup> Please
note the pitfalls of summing hierarchical data in a flat list (see
[Using Column View in the Agenda](13-agenda-views.md#using-column-view-in-the-agenda)).

<sup><a id="fn.80" href="11-refiling-and-archiving.md#fnr.80">80</a></sup> Note the corresponding `STARTUP`
options `logrefile`, `lognoterefile`, and `nologrefile`.

<sup><a id="fn.81" href="12-capture-and-attachments.md#fnr.81">81</a></sup> Org used to offer four different targets for date/week tree
capture.  Now, Org automatically translates these to use
`file+olp+datetree`, applying the `:time-prompt` and `:tree-type`
properties.  Please rewrite your date/week-tree targets using
`file+olp+datetree` since the older targets are now deprecated.

<sup><a id="fn.82" href="12-capture-and-attachments.md#fnr.82">82</a></sup> A date tree is an outline structure with years on the highest
level, months or ISO weeks as sublevels and then dates on the lowest
level.

```
* 2022
** 2022-10 October
*** 2022-10-07 Friday
*** 2022-10-08 Saturday
```

TODO state, priority, tags, statistics cookies, and COMMENT keywords
are allowed in the tree structure.

<sup><a id="fn.83" href="12-capture-and-attachments.md#fnr.83">83</a></sup> When the file name is not absolute,
Org assumes it is relative to `org-directory`.

<sup><a id="fn.84" href="12-capture-and-attachments.md#fnr.84">84</a></sup> If you need one of
these sequences literally, escape the `%` with a backslash.

<sup><a id="fn.85" href="12-capture-and-attachments.md#fnr.85">85</a></sup> If
you define your own link types (see [Adding Hyperlink Types](20-hacking.md#adding-hyperlink-types)), any
property you store with `org-link-store-props` can be accessed in
capture templates in a similar way.

<sup><a id="fn.86" href="12-capture-and-attachments.md#fnr.86">86</a></sup> This is always the other, not the user.  See the variable
`org-link-from-user-regexp`.

<sup><a id="fn.87" href="12-capture-and-attachments.md#fnr.87">87</a></sup> If you move
entries or Org files from one directory to another, you may want to
configure `org-attach-id-dir` to contain an absolute path.

<sup><a id="fn.88" href="13-agenda-views.md#fnr.88">88</a></sup> If
the value of that variable is not a list, but a single file name, then
the list of agenda files in maintained in that external file.

<sup><a id="fn.89" href="13-agenda-views.md#fnr.89">89</a></sup> When using the dispatcher, pressing
<kbd>&lt;</kbd> before selecting a command actually limits the command to
the current file, and ignores `org-agenda-files` until the next
dispatcher command.

<sup><a id="fn.90" href="13-agenda-views.md#fnr.90">90</a></sup> For backward
compatibility, you can also press <kbd>1</kbd> to restrict to the
current buffer.

<sup><a id="fn.91" href="13-agenda-views.md#fnr.91">91</a></sup> For backward compatibility, the universal prefix argument
<kbd>SPC u</kbd> causes all TODO entries to be listed before the agenda.
This feature is deprecated, use the dedicated TODO list, or a block
agenda instead (see [Block agenda](13-agenda-views.md#block-agenda)).

<sup><a id="fn.92" href="13-agenda-views.md#fnr.92">92</a></sup> The
variable `org-anniversary` used in the example is just like
`diary-anniversary`, but the argument order is always according to ISO
and therefore independent of the value of `calendar-date-style`.

<sup><a id="fn.93" href="13-agenda-views.md#fnr.93">93</a></sup> If you
quote alphanumeric characters or underscores with a backslash, that
backslash is ignored.

<sup><a id="fn.94" href="13-agenda-views.md#fnr.94">94</a></sup> You can, however,
disable this by setting `org-agenda-search-headline-for-time` variable
to a `nil` value.

<sup><a id="fn.95" href="13-agenda-views.md#fnr.95">95</a></sup> Custom agenda commands can preset a filter by binding one of
the variables `org-agenda-tag-filter-preset`,
`org-agenda-category-filter-preset`, `org-agenda-effort-filter-preset`
or `org-agenda-regexp-filter-preset` as an option.  This filter is
then applied to the view and persists as a basic filter through
refreshes and more secondary filtering.  The filter is a global
property of the entire agenda view&mdash;in a block agenda, you should
only set this in the global options section, not in the section of an
individual block.

<sup><a id="fn.96" href="13-agenda-views.md#fnr.96">96</a></sup> In Org 9.8.13 the days are actually counted from the first day of the month that the agenda shows, so this is only true in January.

<sup><a id="fn.97" href="13-agenda-views.md#fnr.97">97</a></sup> Only tags filtering is respected
here, effort filtering is ignored.

<sup><a id="fn.98" href="13-agenda-views.md#fnr.98">98</a></sup> You can also create persistent custom
functions through `org-agenda-bulk-custom-functions`.

<sup><a id="fn.99" href="13-agenda-views.md#fnr.99">99</a></sup> This file is parsed for the agenda when
`org-agenda-include-diary` is set.

<sup><a id="fn.100" href="13-agenda-views.md#fnr.100">100</a></sup> You can provide a description for a prefix key by inserting a
cons cell with the prefix and the description.

<sup><a id="fn.101" href="13-agenda-views.md#fnr.101">101</a></sup> *Planned* means here that these entries have some planning
information attached to them, like a timestamp, a scheduled or
a deadline string.  See `org-agenda-entry-types` on how to set what
planning information is taken into account.

<sup><a id="fn.102" href="13-agenda-views.md#fnr.102">102</a></sup> For HTML you need
to install Hrvoje Nikšić&rsquo;s `htmlize.el` as an Emacs package from
[NonGNU ELPA](https://elpa.nongnu.org/) or from
[Hrvoje Nikšić&rsquo;s repository](https://github.com/hniksic/emacs-htmlize).

<sup><a id="fn.103" href="13-agenda-views.md#fnr.103">103</a></sup> To create PDF output, the Ghostscript ps2pdf utility must be
installed on the system.  Selecting a PDF file also creates the
postscript file.

<sup><a id="fn.104" href="13-agenda-views.md#fnr.104">104</a></sup> If you want to store standard views like the weekly agenda
or the global TODO list as well, you need to define custom commands
for them in order to be able to specify file names.

<sup><a id="fn.105" href="13-agenda-views.md#fnr.105">105</a></sup> Quoting depends on the
system you use, please check the FAQ for examples.

<sup><a id="fn.106" href="14-markup-for-rich-contents.md#fnr.106">106</a></sup> The markup will still be recognized.  Just
not highlighted visually in Emacs.

<sup><a id="fn.107" href="14-markup-for-rich-contents.md#fnr.107">107</a></sup> The underlying markup still remains a
sub/superscript.  Only the visual display and export behavior
changes.

<sup><a id="fn.108" href="14-markup-for-rich-contents.md#fnr.108">108</a></sup> You can turn this on by default by setting
the variable `org-pretty-entities`, or on a per-file basis with the
`STARTUP` option `entitiespretty`.

<sup><a id="fn.109" href="14-markup-for-rich-contents.md#fnr.109">109</a></sup> This behavior can be disabled with `-` export setting
(see [Export Settings](15-exporting.md#export-settings)).

<sup><a id="fn.110" href="14-markup-for-rich-contents.md#fnr.110">110</a></sup> LaTeX is a macro system based on Donald&nbsp;E.&nbsp;Knuth&rsquo;s TeX
system.  Many of the features described here as &ldquo;LaTeX&rdquo; are really
from TeX, but for simplicity I am blurring this distinction.

<sup><a id="fn.111" href="14-markup-for-rich-contents.md#fnr.111">111</a></sup> When MathJax is used, only the environments recognized by
MathJax are processed.  When dvipng, dvisvgm, or ImageMagick suite is
used to create images, any LaTeX environment is handled.

<sup><a id="fn.112" href="14-markup-for-rich-contents.md#fnr.112">112</a></sup> These are respectively available at
<https://sourceforge.net/projects/dvipng/>, <http://dvisvgm.bplaced.net/>
and from the ImageMagick suite.  Choose the converter by setting the
variable `org-preview-latex-default-process` accordingly.

<sup><a id="fn.113" href="14-markup-for-rich-contents.md#fnr.113">113</a></sup> Org mode has a method to test if point is inside
such a fragment, see the documentation of the function
`org-inside-LaTeX-fragment-p`.

<sup><a id="fn.114" href="14-markup-for-rich-contents.md#fnr.114">114</a></sup> This works automatically for the HTML backend (it requires
version 1.34 of the `htmlize.el` package, which you need to install).
Fontified code chunks in LaTeX can be achieved using either the
[listings](https://www.ctan.org/pkg/listings) LaTeX package, [minted](https://www.ctan.org/pkg/minted) LaTeX package, or by using
[engrave-faces](https://elpa.gnu.org/packages/engrave-faces.html).  Refer to `org-latex-src-block-backend` for details.

<sup><a id="fn.115" href="14-markup-for-rich-contents.md#fnr.115">115</a></sup> Source code in code blocks may also be evaluated either
interactively or on export.  See [Working with Source Code](18-working-with-source-code.md#working-with-source-code) for more
information on evaluating code blocks.

<sup><a id="fn.116" href="14-markup-for-rich-contents.md#fnr.116">116</a></sup> In the `src` snippets, switches must be placed
right after the language name and before the [header arguments](18-working-with-source-code.md#structure-of-code-blocks)

<sup><a id="fn.117" href="14-markup-for-rich-contents.md#fnr.117">117</a></sup> This requires some
JavaScript which is *not* automatically included in the HTML output:
you have to customize the variable `org-html-head-include-scripts` to
`t` to have it included (it is `nil` by default).

<sup><a id="fn.118" href="14-markup-for-rich-contents.md#fnr.118">118</a></sup> Adding `-k` to `-n -r` *keeps* the labels in the
source code while using line numbers for the links, which might be
useful to explain those in an Org mode example code.

<sup><a id="fn.119" href="14-markup-for-rich-contents.md#fnr.119">119</a></sup> You may select a different
mode with the variable `org-edit-fixed-width-region-mode`.

<sup><a id="fn.120" href="14-markup-for-rich-contents.md#fnr.120">120</a></sup> Image links are
`file:` and `attachment:` links to existing image files; Emacs can
only display the linked images listed in `image-types` variable

<sup><a id="fn.121" href="14-markup-for-rich-contents.md#fnr.121">121</a></sup> What Emacs considers to be an
image depends on `image-file-name-extensions` and
`image-file-name-regexps`.

<sup><a id="fn.122" href="14-markup-for-rich-contents.md#fnr.122">122</a></sup> The width can
be customized in Emacs >= 24.1, built with ImageMagick support.

<sup><a id="fn.123" href="14-markup-for-rich-contents.md#fnr.123">123</a></sup> The corresponding in-buffer
setting is: `#+STARTUP: fninline` or `#+STARTUP: nofninline`.

<sup><a id="fn.124" href="14-markup-for-rich-contents.md#fnr.124">124</a></sup> The
corresponding in-buffer options are `#+STARTUP: fnadjust` and
`#+STARTUP: nofnadjust`.

<sup><a id="fn.125" href="15-exporting.md#fnr.125">125</a></sup> The variable
`org-export-date-timestamp-format` defines how this timestamp is
exported.

<sup><a id="fn.126" href="15-exporting.md#fnr.126">126</a></sup> For export to LaTeX format&mdash;or LaTeX-related formats such as
Beamer&mdash;, the `org-latex-package-alist` variable needs further
configuration.  See [LaTeX specific export settings](15-exporting.md#latex-specific-export-settings).

<sup><a id="fn.127" href="15-exporting.md#fnr.127">127</a></sup> At the moment, some export backends do not obey this
specification.  For example, LaTeX export excludes by default
every unnumbered headline from the table of contents, unless you set
the custom variable `org-latex-toc-include-unnumbered` to `t` or add
`:UNNUMBERED: toc` to the section&rsquo;s properties.

<sup><a id="fn.128" href="15-exporting.md#fnr.128">128</a></sup> Note that `org-link-search-must-match-exact-headline` is
locally bound to non-`nil`.  Therefore, `org-link-search` only matches
headlines and named elements.

<sup><a id="fn.129" href="15-exporting.md#fnr.129">129</a></sup> The macro replacement
can be disabled by setting `org-export-replace-macros` to nil (default
is t).

<sup><a id="fn.130" href="15-exporting.md#fnr.130">130</a></sup> Since commas separate the arguments, commas within arguments
have to be escaped with the backslash character.  So only those
backslash characters before a comma need escaping with another
backslash character.

<sup><a id="fn.131" href="15-exporting.md#fnr.131">131</a></sup> Just like in [Literal Examples](14-markup-for-rich-contents.md#literal-examples), you need to escape
leading `*` with `,` to avoid interpreting them as headings.

<sup><a id="fn.132" href="15-exporting.md#fnr.132">132</a></sup> For less restrictive export limitations,
consider using a select tag (see [Export Settings](15-exporting.md#export-settings)) instead.

<sup><a id="fn.133" href="15-exporting.md#fnr.133">133</a></sup> If `BEAMER_ENV` is set, Org export adds `B_environment` tag
to make it visible.  The tag serves as a visual aid and has no
semantic relevance.

<sup><a id="fn.134" href="15-exporting.md#fnr.134">134</a></sup> By default, Org loads MathJax from
[jsDelivr](https://www.jsdelivr.com/), as recommended in
[Getting Started
with MathJax Components](https://docs.mathjax.org/en/latest/web/start.html).

<sup><a id="fn.135" href="15-exporting.md#fnr.135">135</a></sup> Please note that exported formulas are part of an HTML
document, and that signs such as `<`, `>`, or `&` have special
meanings.  See [MathJax TeX and LaTeX in HTML documents](https://docs.mathjax.org/en/latest/input/tex/html.html#tex-and-latex-in-html-documents).

<sup><a id="fn.136" href="15-exporting.md#fnr.136">136</a></sup> If the
classes on TODO keywords and tags lead to conflicts, use the variables
`org-html-todo-kwd-class-prefix` and `org-html-tag-class-prefix` to
make them unique.

<sup><a id="fn.137" href="15-exporting.md#fnr.137">137</a></sup> The
command will open a PDF file, which is also available for download
from <https://mirrors.ctan.org/info/latex-doc-ptr/latex-doc-ptr.pdf>

<sup><a id="fn.138" href="15-exporting.md#fnr.138">138</a></sup> This does not allow setting different bibliography compilers
for different files.  However, &ldquo;smart&rdquo; LaTeX compilation systems, such
as latexmk, can select the correct bibliography compiler.

<sup><a id="fn.139" href="15-exporting.md#fnr.139">139</a></sup> For example,
[the
ACM article template](https://authors.acm.org/proceedings/production-information/preparing-your-article-with-latex).

<sup><a id="fn.140" href="15-exporting.md#fnr.140">140</a></sup> Minted uses an external Python package for code
highlighting, which requires the flag `-shell-escape` to be added to
`org-latex-pdf-process`.

<sup><a id="fn.141" href="15-exporting.md#fnr.141">141</a></sup> See
[Open
Document Format for Office Applications (OpenDocument) Version 1.2](https://docs.oasis-open.org/office/v1.2/OpenDocument-v1.2.html).

<sup><a id="fn.142" href="15-exporting.md#fnr.142">142</a></sup> See
[MathToWeb](https://mathtoweb.sourceforge.io/).

<sup><a id="fn.143" href="15-exporting.md#fnr.143">143</a></sup> See <https://dlmf.nist.gov/LaTeXML/>.

<sup><a id="fn.144" href="15-exporting.md#fnr.144">144</a></sup> [OpenDocument-v1.2
Specification](https://docs.oasis-open.org/office/v1.2/OpenDocument-v1.2.html)

<sup><a id="fn.145" href="15-exporting.md#fnr.145">145</a></sup> See the `<table:table-template>`
element of the OpenDocument-v1.2 specification.

<sup><a id="fn.146" href="15-exporting.md#fnr.146">146</a></sup> See the attributes `table:template-name`,
`table:use-first-row-styles`, `table:use-last-row-styles`,
`table:use-first-column-styles`, `table:use-last-column-styles`,
`table:use-banding-rows-styles`, and
`table:use-banding-column-styles` of the `<table:table>` element in
the OpenDocument-v1.2 specification.

<sup><a id="fn.147" href="15-exporting.md#fnr.147">147</a></sup> Diary sexp events, except
certain built-in types (see `icalendar-export-sexp-enumerate-all`),
are exported up to `icalendar-export-sexp-enumeration-days` into
future.

<sup><a id="fn.148" href="15-exporting.md#fnr.148">148</a></sup> Unless
otherwise specified, each step of the export process only operates on
the accessible portion of the buffer.  When subtree export is selected
(see [The Export Dispatcher](15-exporting.md#the-export-dispatcher)), the buffer is narrowed to the body of
the selected subtree, so that the rest of the buffer text, except
export keywords, does not contribute to the export output.

<sup><a id="fn.149" href="15-exporting.md#fnr.149">149</a></sup> See transcoders and `:translate-alist` in the docstrings
of `org-export-define-backend` and `org-export-define-derived-backend`.

<sup><a id="fn.150" href="15-exporting.md#fnr.150">150</a></sup> See `inner-template` in the docstring of `org-export-define-backend`.

<sup><a id="fn.151" href="16-publishing.md#fnr.151">151</a></sup> If the publishing
directory is the same as the source directory, `file.org` is exported
as `file.org.org`, so you probably do not want to do this.

<sup><a id="fn.152" href="18-working-with-source-code.md#fnr.152">152</a></sup> The option
`org-babel-no-eval-on-ctrl-c-ctrl-c` can be used to remove code
evaluation from the <kbd>C-c C-c</kbd> key binding.

<sup><a id="fn.153" href="18-working-with-source-code.md#fnr.153">153</a></sup> Actually, the constructs `call_<name>()` and `src_<lang>{}`
are not evaluated when they appear in a keyword (see [Summary of In-Buffer Settings](19-miscellaneous.md#summary-of-in-buffer-settings)).

<sup><a id="fn.154" href="18-working-with-source-code.md#fnr.154">154</a></sup> For noweb literate programming details, see
<https://www.cs.tufts.edu/~nr/noweb/>.

<sup><a id="fn.155" href="18-working-with-source-code.md#fnr.155">155</a></sup> In the following example, attempting to evaluate
the second code block will give an error, because the variables
defined in the first code block will not be defined in the second
block.

```
#+NAME: get-prompt
#+BEGIN_SRC emacs-lisp :var prompt="root> " :var command="ls"
  (concat prompt command)
#+END_SRC

#+RESULTS: get-prompt
: root> ls

#+BEGIN_SRC emacs-lisp :noweb yes
  <<get-prompt>>
#+END_SRC
```

The previous block is expanded without setting `prompt` and `command`
values.

```
#+BEGIN_SRC emacs-lisp
  (concat prompt command)
#+END_SRC
```

<sup><a id="fn.156" href="18-working-with-source-code.md#fnr.156">156</a></sup> The reference is evaluated with
point at the referenced block, using its header arguments (including
inherited)

<sup><a id="fn.157" href="19-miscellaneous.md#fnr.157">157</a></sup> For more information, please refer to the commentary
section in `org-tempo.el`.

<sup><a id="fn.158" href="19-miscellaneous.md#fnr.158">158</a></sup> Org Indent mode also sets `wrap-prefix` correctly for
indenting and wrapping long lines of headlines or text.  This minor
mode also handles Visual Line mode and directly applied settings
through `word-wrap`.

<sup><a id="fn.159" href="19-miscellaneous.md#fnr.159">159</a></sup> This works, but requires extra effort.  Org Indent mode is
more convenient for most applications.

<sup><a id="fn.160" href="19-miscellaneous.md#fnr.160">160</a></sup> `org-adapt-indentation` can also be set to `'headline-data`, in which
case only data lines below the headline will be indented.

<sup><a id="fn.161" href="19-miscellaneous.md#fnr.161">161</a></sup> Note that Org Indent mode also sets the
`wrap-prefix` property, such that Visual Line mode (or purely
setting `word-wrap`) wraps long lines, including headlines,
correctly indented.

<sup><a id="fn.162" href="19-miscellaneous.md#fnr.162">162</a></sup> For a server to host files, consider using a WebDAV server,
such as [Nextcloud](https://nextcloud.com).  Additional help is at this [FAQ entry](https://orgmode.org/worg/org-faq.html#mobileorg_webdav).

<sup><a id="fn.163" href="19-miscellaneous.md#fnr.163">163</a></sup> If Emacs is configured for safe
storing of passwords, then configure the variable
`org-mobile-encryption-password`; please read the docstring of that
variable.

<sup><a id="fn.164" href="19-miscellaneous.md#fnr.164">164</a></sup> Symbolic links in `org-directory` need to have the same name as their
targets.

<sup><a id="fn.165" href="19-miscellaneous.md#fnr.165">165</a></sup> While creating the agendas, Org mode forces `ID` properties
on all referenced entries, so that these entries can be uniquely
identified if Org Mobile flags them for further action.  To avoid
setting properties configure the variable
`org-mobile-force-id-on-agenda-items` to `nil`.  Org mode then relies
on outline paths, assuming they are unique.

<sup><a id="fn.166" href="19-miscellaneous.md#fnr.166">166</a></sup> Checksums are stored automatically in the file `checksums.dat`.

<sup><a id="fn.167" href="19-miscellaneous.md#fnr.167">167</a></sup> The file will
be empty after this operation.

<sup><a id="fn.168" href="19-miscellaneous.md#fnr.168">168</a></sup> By
default, `org-yank-dnd-default-attach-method` is set to nil &ndash; use the same
value as `org-attach-method` (`cp` by default).

<sup><a id="fn.169" href="20-hacking.md#fnr.169">169</a></sup> <https://www.ctan.org/pkg/comment>

<sup><a id="fn.170" href="20-hacking.md#fnr.170">170</a></sup> By default this works only for LaTeX, HTML, and Texinfo.
Configure the variable `orgtbl-radio-table-templates` to install
templates for other modes.

<sup><a id="fn.171" href="20-hacking.md#fnr.171">171</a></sup> If the `TBLFM` keyword contains an odd number of dollar
characters, this may cause problems with Font Lock in LaTeX mode.  As
shown in the example you can fix this by adding an extra line inside
the `comment` environment that is used to balance the dollar
expressions.  If you are using AUCTeX with the font-latex library,
a much better solution is to add the `comment` environment to the
variable `LaTeX-verbatim-environments`.

<sup><a id="fn.172" href="20-hacking.md#fnr.172">172</a></sup> The `agenda*` view is the same as `agenda`
except that it only considers *appointments*, i.e., scheduled and
deadline items that have a time specification `[h]h:mm` in their
timestamps.

<sup><a id="fn.173" href="20-hacking.md#fnr.173">173</a></sup> Note that, for
`org-odd-levels-only`, a level number corresponds to order in the
hierarchy, not to the number of stars.

---

[← Command index](24-command-index.md) · [Contents](README.md)
