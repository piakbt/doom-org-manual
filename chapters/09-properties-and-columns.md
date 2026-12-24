<a id="properties-and-columns"></a>

# Properties and Columns

A property is a key-value pair associated with an entry.  Properties
can be set, so they are associated with a single entry, with every
entry in a tree, or with the whole buffer.

There are two main applications for properties in Org mode.  First,
properties are like tags, but with a value.  Imagine maintaining
a file where you document bugs and plan releases for a piece of
software.  Instead of using tags like `release_1`, `release_2`, you
can use a property, say `Release`, that in different subtrees has
different values, such as `1.0` or `2.0`.  Second, you can use
properties to implement (very basic) database capabilities in an Org
buffer.  Imagine keeping track of your music CDs, where properties
could be things such as the album, artist, date of release, number of
tracks, and so on.

Properties can be conveniently edited and viewed in column view (see
[Column View](#column-view)).


<a id="property-syntax"></a>

## Property Syntax

Properties are key&ndash;value pairs.  When they are associated with
a single entry or with a tree they need to be inserted into a special
drawer (see [Drawers](04-document-structure.md#drawers)) with the name `PROPERTIES`, which has to be
located right below a headline, and its planning line (see [Deadlines and Scheduling](10-dates-and-times.md#deadlines-and-scheduling)) when applicable.  Each property is specified on
a single line, with the key&mdash;surrounded by colons&mdash;first, and the
value after it.  Keys are case-insensitive.  Here is an example:

```
* CD collection
** Classic
*** Goldberg Variations
    :PROPERTIES:
    :Title:     Goldberg Variations
    :Composer:  J.S. Bach
    :Artist:    Glenn Gould
    :Publisher: Deutsche Grammophon
    :NDisks:    1
    :END:
```

Depending on the value of `org-use-property-inheritance`, a property
set this way is associated either with a single entry, or with the
subtree defined by the entry, see [Property Inheritance](#property-inheritance).

You may define the allowed values for a particular property `Xyz` by
setting a property `Xyz_ALL`.  This special property is *inherited*,
so if you set it in a level 1 entry, it applies to the entire tree.
When allowed values are defined, setting the corresponding property
becomes easier and is less prone to typing errors.  For the example
with the CD collection, we can pre-define publishers and the number of
disks in a box like this:

```
* CD collection
  :PROPERTIES:
  :NDisks_ALL:  1 2 3 4
  :Publisher_ALL: "Deutsche Grammophon" Philips EMI
  :END:
```

Properties can be inserted at the buffer level.  That means they apply
before the first headline and can be inherited by all entries in a
file.  Property blocks defined before the first headline must be at
the top of the buffer with only comments above them.

Properties can also be defined using lines like:

    #+PROPERTY: NDisks_ALL 1 2 3 4

If you want to add to the value of an existing property, append a `+`
to the property name.  The following results in the property `var`
having the values `foo` and `bar`.

```
#+PROPERTY: var  foo
#+PROPERTY: var+ bar
```

Using the appended `+`, it is also possible to add to the values of
inherited properties.  The following results in the `Genres` property
having the values `Classic`, `Baroque`, and `Keyboard music` under the
`Goldberg Variations` subtree.

```
* CD collection
** Classic
    :PROPERTIES:
    :Genres: Classic
    :END:
*** Goldberg Variations
    :PROPERTIES:
    :Title:     Goldberg Variations
    :Composer:  J.S. Bach
    :Artist:    Glenn Gould
    :Publisher: Deutsche Grammophon
    :NDisks:    1
    :Genres+:   Baroque
    :Genres+:   Keyboard music
    :END:
```

Note that a property can only have multiple entries per drawer when
used with the appended `+`.  When a property has multiple entries
without `+`, the result is undefined.

Property values set with the global variable `org-global-properties`
can be inherited by all entries in all Org files.

The following commands help to work with properties:

-   **<kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup> (`pcomplete`):** After an initial colon in a line, complete property keys.  All keys
    used in the current file are offered as possible completions.

-   **<kbd>SPC m o</kbd> (`org-set-property`):** Set a property.  This prompts for a property name and a value.  If
    necessary, the property drawer is created as well.

-   **<kbd>SPC u M-x org-insert-drawer</kbd>:** Insert a property drawer into the current entry.  The drawer is
    inserted early in the entry, but after the lines with planning
    information like deadlines.  If before first headline the drawer is
    inserted at the top of the drawer after any potential comments.

-   **<kbd>C-c C-c</kbd> (`org-property-action`):** With point in a property drawer, this executes property commands.

-   **<kbd>SPC m o</kbd> (`org-set-property`):** Set a property in the current entry.  Both the property and the
    value can be inserted using completion.

-   **<kbd>C-S-l</kbd> (`org-property-next-allowed-value`),  <kbd>C-S-h</kbd> (`org-property-previous-allowed-value`):** Switch property at point to the next/previous allowed value.

-   **<kbd>C-c C-c d</kbd> (`org-delete-property`):** Remove a property from the current entry.

-   **<kbd>C-c C-c D</kbd> (`org-delete-property-globally`):** Globally remove a property, from all entries in the current file.

-   **<kbd>C-c C-c c</kbd> (`org-compute-property-at-point`):** Compute the property at point, using the operator and scope from the
    nearest column format definition.


<a id="special-properties"></a>

## Special Properties

Special properties provide an alternative access method to Org mode
features, like the TODO state or the priority of an entry, discussed
in the previous chapters.  This interface exists so that you can
include these states in a column view (see [Column View](#column-view)), or to use
them in queries.  The following property names are special and should
not be used as keys in the properties drawer:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>ALLTAGS</code></td>
<td class="org-left">All tags, including inherited ones.</td>
</tr>

<tr>
<td class="org-left"><code>BLOCKED</code></td>
<td class="org-left"><code>t</code> if task is currently blocked by children or siblings.</td>
</tr>

<tr>
<td class="org-left"><code>CATEGORY</code></td>
<td class="org-left">The category of an entry.</td>
</tr>

<tr>
<td class="org-left"><code>CLOCKSUM</code></td>
<td class="org-left">The sum of CLOCK intervals in the subtree.  <code>org-clock-sum</code></td>
</tr>

<tr>
<td class="org-left">&nbsp;</td>
<td class="org-left">must be run first to compute the values in the current buffer.</td>
</tr>

<tr>
<td class="org-left"><code>CLOCKSUM_T</code></td>
<td class="org-left">The sum of CLOCK intervals in the subtree for today.</td>
</tr>

<tr>
<td class="org-left">&nbsp;</td>
<td class="org-left"><code>org-clock-sum-today</code> must be run first to compute the</td>
</tr>

<tr>
<td class="org-left">&nbsp;</td>
<td class="org-left">values in the current buffer.</td>
</tr>

<tr>
<td class="org-left"><code>CLOSED</code></td>
<td class="org-left">When was this entry closed?</td>
</tr>

<tr>
<td class="org-left"><code>DEADLINE</code></td>
<td class="org-left">The deadline timestamp.</td>
</tr>

<tr>
<td class="org-left"><code>FILE</code></td>
<td class="org-left">The filename the entry is located in.</td>
</tr>

<tr>
<td class="org-left"><code>ITEM</code></td>
<td class="org-left">The headline of the entry.</td>
</tr>

<tr>
<td class="org-left"><code>PRIORITY</code></td>
<td class="org-left">The priority of the entry, a string with a single letter.</td>
</tr>

<tr>
<td class="org-left"><code>SCHEDULED</code></td>
<td class="org-left">The scheduling timestamp.</td>
</tr>

<tr>
<td class="org-left"><code>TAGS</code></td>
<td class="org-left">The tags defined directly in the headline.</td>
</tr>

<tr>
<td class="org-left"><code>TIMESTAMP</code></td>
<td class="org-left">The first active keyword-less timestamp in the entry.<sup><a id="fnr.51" class="footref" href="25-footnotes.md#fn.51" role="doc-backlink">51</a></sup></td>
</tr>

<tr>
<td class="org-left"><code>TIMESTAMP_IA</code></td>
<td class="org-left">The first inactive keyword-less timestamp in the entry.</td>
</tr>

<tr>
<td class="org-left"><code>TODO</code></td>
<td class="org-left">The TODO keyword of the entry.</td>
</tr>
</tbody>
</table>


<a id="property-searches"></a>

## Property Searches

To create sparse trees and special lists with selection based on
properties, the same commands are used as for tag searches (see [Tag Searches](08-tags.md#tag-searches)).

-   **<kbd>SPC m s s m</kbd> or <kbd>C-c \</kbd> (`org-match-sparse-tree`):** Create a sparse tree with all matching entries.  With
    a <kbd>SPC u</kbd> prefix argument, ignore headlines that are not
    a TODO line.

-   **<kbd>SPC n a m</kbd> (`org-tags-view`):** Create a global list of tag/property matches from all agenda files.

-   **<kbd>SPC n a M</kbd> (`org-tags-view`):** Create a global list of tag matches from all agenda files, but check
    only TODO items.

The syntax for the search string is described in [Matching tags and properties](13-agenda-views.md#matching-tags-and-properties).

There is also a special command for creating sparse trees based on a
single property:

-   **<kbd>SPC m s s p</kbd>:** Create a sparse tree based on the value of a property.  This first
    prompts for the name of a property, and then for a value.  A sparse
    tree is created with all entries that define this property with the
    given value.  If you enclose the value in curly braces, it is
    interpreted as a regular expression and matched against the property
    values (see [Regular Expressions](19-miscellaneous.md#regular-expressions)).


<a id="property-inheritance"></a>

## Property Inheritance

The outline structure of Org documents lends itself to an inheritance
model of properties: if the parent in a tree has a certain property,
the children can inherit this property.  Org mode does not turn this
on by default, because it can slow down property searches
significantly and is often not needed.  However, if you find
inheritance useful, you can turn it on by setting the variable
`org-use-property-inheritance`.  It may be set to `t` to make all
properties inherited from the parent, to a list of properties that
should be inherited, or to a regular expression that matches inherited
properties.  If a property has the value `nil`, this is interpreted as
an explicit un-define of the property, so that inheritance search
stops at this value and returns `nil`.

Org mode has a few properties for which inheritance is hard-coded, at
least for the special applications for which they are used:

-   **`COLUMNS`:** The `COLUMNS` property defines the format of column view (see
    [Column View](#column-view)).  It is inherited in the sense that the level where
    a `COLUMNS` property is defined is used as the starting point for
    a column view table, independently of the location in the subtree
    from where columns view is turned on.

-   **`CATEGORY`:** For agenda view, a category set through a `CATEGORY` property
    applies to the entire subtree.

-   **`ARCHIVE`:** For archiving, the `ARCHIVE` property may define the archive
    location for the entire subtree (see [Moving a tree to an archive file](11-refiling-and-archiving.md#moving-a-tree-to-an-archive-file)).

-   **`LOGGING`:** The `LOGGING` property may define logging settings for an entry or
    a subtree (see [Tracking TODO state changes](07-todo-items.md#tracking-todo-state-changes)).


<a id="column-view"></a>

## Column View

A great way to view and edit properties in an outline tree is *column
view*.  In column view, each heading is turned into a table row.
Columns in this table provide access to properties of the entries.
Org mode implements columns by overlaying a tabular structure over the
headline of each item.  While the headlines have been turned into
a table row, you can still change the visibility of the outline tree.
For example, you get a compact table by switching to &ldquo;contents&rdquo;
view---<kbd>S-TAB</kbd> <kbd>S-TAB</kbd>, or simply <kbd>c</kbd>
while column view is active&mdash;but you can still open, read, and edit
the entry below each headline.  Or, you can switch to column view
after executing a sparse tree command and in this way get a table only
for the selected items.  Column view also works in agenda buffers (see
[Agenda Views](13-agenda-views.md#agenda-views)) where queries have collected selected items, possibly
from a number of files.


<a id="defining-columns"></a>

### Defining columns

Setting up a column view first requires defining the columns.  This is
done by defining a column format line.


<a id="scope-of-column-definitions"></a>

#### Scope of column definitions

To specify a format that only applies to a specific tree, add
a `COLUMNS` property to the top node of that tree, for example:

```
** Top node for columns view
   :PROPERTIES:
   :COLUMNS: %25ITEM %TAGS %PRIORITY %TODO
   :END:
```

A `COLUMNS` property within a property drawer before first headline
will apply to the entire file.  As an addition to property drawers,
keywords can also be defined for an entire file using a line like:

    #+COLUMNS: %25ITEM %TAGS %PRIORITY %TODO

If a `COLUMNS` property is present in an entry, it defines columns for
the entry itself, and for the entire subtree below it.  Since the
column definition is part of the hierarchical structure of the
document, you can define columns on level 1 that are general enough
for all sublevels, and more specific columns further down, when you
edit a deeper part of the tree.


<a id="column-attributes"></a>

#### Column attributes

A column definition sets the attributes of a column.  The general
definition looks like this:

    %[WIDTH]PROPERTY[(TITLE)][{SUMMARY-TYPE}]

Except for the percent sign and the property name, all items are
optional.  The individual parts have the following meaning:

-   **WIDTH:** An integer specifying the width of the column in characters.  If
    omitted, the width is determined automatically.

-   **PROPERTY:** The property that should be edited in this column.  Special
    properties representing metadata are allowed here as well (see
    [Special Properties](#special-properties)).

-   **TITLE:** The header text for the column.  If omitted, the property name is
    used.

-   **SUMMARY-TYPE:** The summary type.  If specified, the column values for parent
    headings are computed from the direct children.  If there is any
    existing property defined for the parent nodes, it is not used in
    the calculations.
    
    When there is an existing property in parent heading, Org does not
    only overlay the computed value in the column view, but also
    overwrites the property value in parent&rsquo;s property drawer<sup><a id="fnr.52" class="footref" href="25-footnotes.md#fn.52" role="doc-backlink">52</a></sup>.
    
    Summary type is ignored for special properties.
    
    Supported summary types are:
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>+</code></td>
    <td class="org-left">Sum numbers in this column.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>+;%.1f</code></td>
    <td class="org-left">Like <code>+</code>, but format result with <code>%.1f</code>.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>$</code></td>
    <td class="org-left">Currency, short for <code>+;%.2f</code>.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>min</code></td>
    <td class="org-left">Smallest number in column.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>max</code></td>
    <td class="org-left">Largest number.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>mean</code></td>
    <td class="org-left">Arithmetic mean of numbers.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>X</code></td>
    <td class="org-left">Checkbox status, <code>[X]</code> if all children are <code>[X]</code>.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>X/</code></td>
    <td class="org-left">Checkbox status, <code>[n/m]</code>.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>X%</code></td>
    <td class="org-left">Checkbox status, <code>[n%]</code>.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>:</code></td>
    <td class="org-left">Sum times, HH:MM, plain numbers are minutes.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>:min</code></td>
    <td class="org-left">Smallest time value in column.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>:max</code></td>
    <td class="org-left">Largest time value.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>:mean</code></td>
    <td class="org-left">Arithmetic mean of time values.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>@min</code></td>
    <td class="org-left">Minimum age<sup><a id="fnr.53" class="footref" href="25-footnotes.md#fn.53" role="doc-backlink">53</a></sup> (in days/hours/mins/seconds).</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>@max</code></td>
    <td class="org-left">Maximum age (in days/hours/mins/seconds).</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>@mean</code></td>
    <td class="org-left">Arithmetic mean of ages (in days/hours/mins/seconds).</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>est+</code></td>
    <td class="org-left">Add low-high estimates.</td>
    </tr>
    </tbody>
    </table>
    
    You can also define custom summary types by setting
    `org-columns-summary-types`.

The `est+` summary type requires further explanation.  It is used for
combining estimates, expressed as low-high ranges.  For example,
instead of estimating a particular task will take 5 days, you might
estimate it as 5&ndash;6 days if you&rsquo;re fairly confident you know how much
work is required, or 1&ndash;10 days if you do not really know what needs
to be done.  Both ranges average at 5.5 days, but the first represents
a more predictable delivery.

When combining a set of such estimates, simply adding the lows and
highs produces an unrealistically wide result.  Instead, `est+` adds
the statistical mean and variance of the subtasks, generating a final
estimate from the sum.  For example, suppose you had ten tasks, each
of which was estimated at 0.5 to 2 days of work.  Straight addition
produces an estimate of 5 to 20 days, representing what to expect if
everything goes either extremely well or extremely poorly.  In
contrast, `est+` estimates the full job more realistically, at 10&ndash;15
days.

Here is an example for a complete columns definition, along with
allowed values<sup><a id="fnr.54" class="footref" href="25-footnotes.md#fn.54" role="doc-backlink">54</a></sup>.

```
:COLUMNS:  %25ITEM %9Approved(Approved?){X} %Owner %11Status \
                   %10Time_Estimate{:}
:Owner_ALL:    Tammy Mark Karl Lisa Don
:Status_ALL:   "In progress" "Not started yet" "Finished" ""
:Approved_ALL: "[ ]" "[X]"
```

The first column, `%25ITEM`, means the first 25 characters of the item
itself, i.e., of the headline.  You probably always should start the
column definition with the `ITEM` specifier.  The other specifiers
create columns `Owner` with a list of names as allowed values, for
`Status` with four different possible values, and for a checkbox field
`Approved`.  When no width is given after the `%` character, the
column is exactly as wide as it needs to be in order to fully display
all values.  The `Approved` column does have a modified title
(`Approved?`, with a question mark).  Summaries are created for the
`Time_Estimate` column by adding time duration expressions like HH:MM,
and for the `Approved` column, by providing an `[X]` status if all
children have been checked.

The `CLOCKSUM` and `CLOCKSUM_T` column properties are special, they
list the sums of `CLOCK:` intervals in the subtree, either for all
clocks (`CLOCKSUM`) or just for today (`CLOCKSUM_T`).  Unlike `:`
summary type that ignores property values in parent headings, all the
`CLOCK:` intervals are summed up, including `CLOCK:` lines within
parent headings.


<a id="summaries-in-deeply-nested-hierarchy"></a>

##### Summaries in deeply nested hierarchy

When computing summaries of deeply nested headings, the summaries are
computed recursively, from the deepest level to the shallowest.  Here
is an example:

```
#+BEGIN: columnview :indent t :format "%ITEM %EFFORT{:mean}" :id global
| ITEM               | EFFORT  |
|--------------------+---------|
| Top level          | 3h 0min |
| \_  Intermediate 1 | 1h 0min |
| \_        Leaf 1   | 1h      |
| \_    Leaf 2       | 1h      |
| \_    Leaf 3       | 1h      |
| \_  Intermediate 2 | 5h      |
#+END:

* Top level
** Intermediate 1
:PROPERTIES:
:EFFORT:   *unused*, will be set to 1h 0min (mean of the leaf nodes)
:END:
***** Leaf 1
:PROPERTIES:
:EFFORT: 1h
:END:
*** Leaf 2
:PROPERTIES:
:EFFORT: 1h
:END:
*** Leaf 3
:PROPERTIES:
:EFFORT: 1h
:END:
** Intermediate 2
:PROPERTIES:
:EFFORT: 5h
:END:
```


<a id="using-column-view"></a>

### Using column view

> **Doom:** The keys below work as described, even in Normal state,
> because column view takes precedence over Evil.  You can also move with
> <kbd>h</kbd>, <kbd>j</kbd>, <kbd>k</kbd> and <kbd>l</kbd>.  Here
> <kbd>M-LEFT</kbd> and similar keys must be the real arrow keys.


<a id="turning-column-view-on-or-off"></a>

#### Turning column view on or off

-   **<kbd>C-c C-x C-c</kbd> (`org-columns`):** Turn on column view.  If point is before the first headline in the
    file, column view is turned on for the entire file, using the
    `#+COLUMNS` definition.  If point is somewhere inside the outline,
    this command searches the hierarchy, up from point, for a `COLUMNS`
    property that defines a format.  When one is found, the column view
    table is established for the tree starting at the entry that
    contains the `COLUMNS` property.  If no such property is found, the
    format is taken from the `#+COLUMNS` line or from the variable
    `org-columns-default-format`, and column view is established for the
    current entry and its subtree.

-   **<kbd>r</kbd> or <kbd>g</kbd> on a columns view line (`org-columns-redo`):** Recreate the column view, to include recent changes made in the
    buffer.

-   **<kbd>C-c C-c</kbd> or <kbd>q</kbd> on a columns view line (`org-columns-quit`):** Exit column view.


<a id="editing-values"></a>

#### Editing values

-   **<kbd>LEFT</kbd>, <kbd>RIGHT</kbd>, <kbd>UP</kbd>, <kbd>DOWN</kbd>:** Move through the column view from field to field.

-   **<kbd>1..9,0</kbd>:** Directly select the Nth allowed value, <kbd>0</kbd> selects the
    10th value.

-   **<kbd>n</kbd> or <kbd>S-RIGHT</kbd> (`org-columns-next-allowed-value`) and <kbd>p</kbd> or <kbd>S-LEFT</kbd> (`org-columns-previous-allowed-value`):** Switch to the next/previous allowed value of the field.  For this,
    you have to have specified allowed values for a property.

-   **<kbd>e</kbd> (`org-columns-edit-value`):** Edit the property at point.  For the special properties, this
    invokes the same interface that you normally use to change that
    property.  For example, the tag completion or fast selection
    interface pops up when editing a `TAGS` property.

-   **<kbd>C-c C-c</kbd> (`org-columns-toggle-or-columns-quit`):** When there is a checkbox at point, toggle it.  Else exit column
    view.

-   **<kbd>v</kbd> (`org-columns-show-value`):** View the full value of this property.  This is useful if the width
    of the column is smaller than that of the value.

-   **<kbd>a</kbd> (`org-columns-edit-allowed`):** Edit the list of allowed values for this property.  If the list is
    found in the hierarchy, the modified values are stored there.  If no
    list is found, the new value is stored in the first entry that is
    part of the current column view.


<a id="modifying-column-view-on-the-fly"></a>

#### Modifying column view on-the-fly

-   **<kbd>&lt;</kbd> (`org-columns-narrow`) and <kbd>&gt;</kbd> (`org-columns-widen`):** Make the column narrower/wider by one character.

-   **<kbd>S-M-RIGHT</kbd> (`org-columns-new`):** Insert a new column, to the left of the current column.

-   **<kbd>S-M-LEFT</kbd> (`org-columns-delete`):** Delete the current column.

-   **<kbd>M-LEFT</kbd> (`org-columns-move-left`):** Move the current column left.

-   **<kbd>M-RIGHT</kbd> (`org-columns-move-right`):** Move the current column right.

-   **<kbd>M-UP</kbd> (`org-columns-move-row-up`):** Move the current row up.

-   **<kbd>M-DOWN</kbd> (`org-columns-move-row-down`):** Move the current row down.


<a id="capturing-column-view"></a>

### Capturing column view

Since column view is just an overlay over a buffer, it cannot be
exported or printed directly.  If you want to capture a column view,
use a `columnview` dynamic block (see [Dynamic Blocks](20-hacking.md#dynamic-blocks)).  The frame of
this block looks like this:

```
* The column view
#+BEGIN: columnview :hlines 1 :id "label"

#+END:
```

This dynamic block has the following parameters:

-   **`:id`:** This is the most important parameter.  Column view is a feature that
    is often localized to a certain (sub)tree, and the capture block
    might be at a different location in the file.  To identify the tree
    whose view to capture, you can use four values:
    -   **`local`:** Use the tree in which the capture block is located.
    
    -   **`global`:** Make a global view, including all headings in the file.
    
    -   **`file:FILENAME`:** Run column view at the top of the FILENAME file.
    
    -   **`LABEL`:** Call column view in the tree that has an `ID` property with the
        value LABEL.  You can use <kbd>M-x org-id-copy</kbd> to
        create a globally unique ID for the current entry and copy it to
        the kill-ring.

-   **`:match`:** When set to a string, use this as a tags/property match filter to
    select only a subset of the headlines in the scope set by the `:id`
    parameter.

-   **`:hlines`:** When `t`, insert an hline after every line.  When a number N, insert
    an hline before each headline with level `<= N`.

-   **`:vlines`:** When non-`nil`, force column groups to get vertical lines.

-   **`:maxlevel`:** When set to a number, do not capture entries below this level.

-   **`:skip-empty-rows`:** When non-`nil`, skip rows where the only non-empty specifier of
    the column view is `ITEM`.

-   **`:exclude-tags`:** List of tags to exclude from column view table: entries with these
    tags will be excluded from the column view.

-   **`:indent`:** When non-`nil`, indent each `ITEM` field according to its level.

-   **`:link`:** When non-`nil`, link the `ITEM` headlines in the table to their
    origins.

-   **`:format`:** Specify a column attribute (see [Column attributes](#column-attributes)) for the dynamic
    block.

-   **`:formatter`:** A function to format column view data and insert it into the buffer.
    See the option `org-columns-dblock-formatter`.

The following commands insert or update the dynamic block:

-   **`org-columns-insert-dblock`:** Insert a dynamic block capturing a column view.  Prompt for the
    scope or ID of the view.
    
    This command can be invoked by calling
    `org-dynamic-block-insert-dblock` (<kbd>C-c C-x x</kbd>) and
    selecting &ldquo;columnview&rdquo; (see [Dynamic Blocks](20-hacking.md#dynamic-blocks)).

-   **<kbd>C-c C-c</kbd> <kbd>C-c C-x C-u</kbd> (`org-dblock-update`):** Update dynamic block at point.  Point needs to be on the `#+BEGIN`
    line of the dynamic block.

-   **<kbd>SPC u C-c C-x C-u</kbd> (`org-update-all-dblocks`):** Update all dynamic blocks (see [Dynamic Blocks](20-hacking.md#dynamic-blocks)).  This is useful if
    you have several clock table blocks, column-capturing blocks or
    other dynamic blocks in a buffer.

You can add formulas to the column view table, and you may add plotting
instructions in front of the table&mdash;these survive an update of the
block.  If there is a `TBLFM` keyword after the table, the table is
recalculated automatically after an update.

An alternative way to capture and process property values into a table
is provided by Eric Schulte&rsquo;s `org-collector.el`, which is a package
in `org-contrib`<sup><a id="fnr.55" class="footref" href="25-footnotes.md#fn.55" role="doc-backlink">55</a></sup>.  It provides a general API to collect
properties from entries in a certain scope, and arbitrary Lisp
expressions to process these values before inserting them into a table
or a dynamic block.

---

[← Tags](08-tags.md) · [Contents](README.md) · [Dates and Times →](10-dates-and-times.md)
