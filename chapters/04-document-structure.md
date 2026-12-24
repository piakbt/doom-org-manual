<a id="document-structure"></a>

# Document Structure

Org is an outliner.  Outlines allow a document to be organized in
a hierarchical structure, which, at least for me, is the best
representation of notes and thoughts.  An overview of this structure
is achieved by folding, i.e., hiding large parts of the document to
show only the general document structure and the parts currently being
worked on.  Org greatly simplifies the use of outlines by compressing
the show and hide functionality into a single command, `org-cycle`,
which is bound to the <kbd>TAB</kbd> key.


<a id="headlines"></a>

## Headlines

Headlines define the structure of an outline tree.  Org headlines
start on the left margin<sup><a id="fnr.1" class="footref" href="25-footnotes.md#fn.1" role="doc-backlink">1</a></sup> with one or more stars followed by
a space.  For example:

```
* First (top) level headline
** Second level
*** Third level
    some text
*** Third level
    more text
* Another first (top) level headline
```

The name defined in `org-footnote-section` is reserved.  Do not use it
as a title for your own headings.

Some people find the many stars too noisy and would prefer an outline
that has whitespace followed by a single star as headline markers.
This can be achieved using the Org Indent minor mode.  See [A Cleaner Outline View](19-miscellaneous.md#a-cleaner-outline-view) for more information.

Headlines are not numbered.  However, you may want to dynamically
number some, or all, of them.  See [Dynamic Headline Numbering](19-miscellaneous.md#dynamic-headline-numbering).

An empty line after the end of a subtree is considered part of it and
is hidden when the subtree is folded.  However, if you leave at least
two empty lines, one empty line remains visible after folding the
subtree, in order to structure the collapsed view.  See the variable
`org-cycle-separator-lines` to modify this behavior.


<a id="visibility-cycling"></a>

## Visibility Cycling


<a id="global-and-local-cycling"></a>

### Global and local cycling

> **Doom:** <kbd>TAB</kbd> on a headline switches only between two
> states, folded and children, and ignores prefix arguments.  To get the
> three states described below, add this to `config.el`:
> 
>     (after! org
>       (remove-hook 'org-tab-first-hook #'+org-cycle-only-current-subtree-h))
> 
> You also have the Vim fold keys: <kbd>z a</kbd> toggles, <kbd>z o</kbd> and
> <kbd>z c</kbd> open and close, <kbd>z O</kbd> opens the whole subtree,
> <kbd>z M</kbd> and <kbd>z R</kbd> close and open everything, <kbd>z m</kbd>
> and <kbd>z r</kbd> show one level less or more.

Outlines make it possible to hide parts of the text in the buffer.
Org uses just two commands, bound to <kbd>TAB</kbd> and
<kbd>S-TAB</kbd>, to change the visibility in the buffer.

-   **<kbd>TAB</kbd> (`org-cycle`):** *Subtree cycling*: Rotate current subtree among the states
    
    ```
    ,-> FOLDED -> CHILDREN -> SUBTREE --.
    '-----------------------------------'
    ```
    
    Point must be on a headline for this to work<sup><a id="fnr.2" class="footref" href="25-footnotes.md#fn.2" role="doc-backlink">2</a></sup>.

-   **<kbd>S-TAB</kbd> (`org-global-cycle`):** *Global cycling*: Rotate the entire buffer among the states
    
    ```
    ,-> OVERVIEW -> CONTENTS -> SHOW ALL --.
    '--------------------------------------'
    ```
    
    When <kbd>S-TAB</kbd> is called with a numeric prefix argument
    N, view contents only up to headlines of level
    N.
    
    Note that inside tables (see [Tables](05-tables.md#tables)), <kbd>S-TAB</kbd> jumps to the
    previous field instead.
    
    You can run global cycling using <kbd>TAB</kbd> only if point is at
    the very beginning of the buffer, but not on a headline, and
    `org-cycle-global-at-bob` is set to a non-`nil` value.

-   **<kbd>SPC : org-cycle-set-startup-visibility</kbd> (`org-cycle-set-startup-visibility`):** Switch back to the startup visibility of the buffer (see [Initial visibility](#initial-visibility)).

-   **<kbd>z R</kbd> (`+org/open-all-folds`):** Show all, including drawers.

-   **<kbd>C-c C-r</kbd> (`org-reveal`):** Reveal context around point, showing the current entry, the
    following heading, and the hierarchy above.  It is useful for working
    near a location that has been exposed by a sparse tree command (see
    [Sparse Trees](#sparse-trees)) or an agenda command (see [Commands in the Agenda Buffer](13-agenda-views.md#commands-in-the-agenda-buffer)).  With a prefix argument, show, on each level, all sibling
    headings.  With a double prefix argument, also show the entire
    subtree of the parent.

-   **<kbd>C-c C-k</kbd> (`org-show-branches`):** Expose all the headings of the subtree, but not their bodies.

-   **<kbd>z k</kbd> (`org-fold-show-children`):** Expose all direct children of the subtree.  With a numeric prefix
    argument N, expose all children down to level
    N.

-   **<kbd>z n</kbd> (`org-tree-to-indirect-buffer`):** Show the current subtree in an indirect buffer<sup><a id="fnr.3" class="footref" href="25-footnotes.md#fn.3" role="doc-backlink">3</a></sup>.  With
    a numeric prefix argument N, go up to level N
    and then take that tree.  If N is negative, then go up
    that many levels.  With a <kbd>SPC u</kbd> prefix, do not remove the
    previously used indirect buffer.

-   **<kbd>C-c C-x v</kbd> (`org-copy-visible`):** Copy the *visible* text in the region into the kill ring.


<a id="initial-visibility"></a>

### Initial visibility

When Emacs first visits an Org file, the global state is set to
`showeverything`, i.e., all file content is visible<sup><a id="fnr.4" class="footref" href="25-footnotes.md#fn.4" role="doc-backlink">4</a></sup>.  This can be configured through the
variable `org-startup-folded`, or on a per-file basis by adding one of
the following lines anywhere in the buffer:

```
#+STARTUP: overview
#+STARTUP: content
#+STARTUP: showall
#+STARTUP: show2levels
#+STARTUP: show3levels
#+STARTUP: show4levels
#+STARTUP: show5levels
#+STARTUP: showeverything
```

Furthermore, any entries with a `VISIBILITY` property (see [Properties and Columns](09-properties-and-columns.md#properties-and-columns)) get their visibility adapted accordingly.  Allowed values
for this property are `folded`, `children`, `content`, and `all`.

-   **<kbd>SPC : org-cycle-set-startup-visibility</kbd> (`org-cycle-set-startup-visibility`):** Switch back to the startup visibility of the buffer, i.e., whatever
    is requested by startup options and `VISIBILITY` properties in
    individual entries.


<a id="catching-invisible-edits"></a>

### Catching invisible edits

Sometimes you may inadvertently edit an invisible part of the buffer
and be confused about what has been edited and how to undo the mistake.
By default, Org prevents such edits for a limited set of user
commands.  Users can control which commands are affected by
customizing `org-fold-catch-invisible-edits-commands`.

The strategy used to decide if a given edit is dangerous is controlled
by `org-fold-catch-invisible-edits`.  See the docstring of this option
for the available strategies.  Set the option to `nil` to disable
catching invisible edits completely.


<a id="motion"></a>

## Motion

> **Doom:** <kbd>g j</kbd> and <kbd>g k</kbd> move by element (paragraph,
> list, table, heading), <kbd>g h</kbd> goes out to the parent and
> <kbd>g l</kbd> into the first child.  <kbd>C-o</kbd> returns to where you
> were before a jump.  <kbd>SPC m /</kbd> (`consult-org-agenda`) jumps to
> a heading in any agenda file.

The following commands jump to other headlines in the buffer.

-   **<kbd>] ]</kbd> (`org-next-visible-heading`):** Next heading.

-   **<kbd>[ [</kbd> (`org-previous-visible-heading`):** Previous heading.

-   **<kbd>] h</kbd> (`org-forward-heading-same-level`):** Next heading same level.

-   **<kbd>[ h</kbd> (`org-backward-heading-same-level`):** Previous heading same level.

-   **<kbd>z u</kbd> (`outline-up-heading`):** Backward to higher level heading.

-   **<kbd>SPC m .</kbd> (`consult-org-heading`):** Jump to a heading in this file, with completion and a preview.  This
    replaces the stock command `org-goto` on <kbd>C-c C-j</kbd>, whose menu
    does not work well together with Evil.


<a id="structure-editing"></a>

## Structure Editing

> **Doom:** The quickest way to add a heading is <kbd>C-RET</kbd>, which
> also enters Insert state.  <kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup> is for use while typing.  In
> Doom it does not split the line, and the new heading always goes after the
> current subtree.
> 
> For Vim-style editing there are text objects: <kbd>a R</kbd> and
> <kbd>i R</kbd> for a subtree, <kbd>a r</kbd> and <kbd>i r</kbd> for a list,
> table or block, <kbd>a E</kbd> for an element, <kbd>a e</kbd> for a link,
> timestamp or table cell.  Select first, then act: <kbd>v a R d</kbd> deletes
> a subtree.  See [Known problems](23-known-problems.md#known-problems) for <kbd>d a R</kbd>.
> <kbd>&gt; &gt;</kbd> and <kbd>&lt; &lt;</kbd> demote and promote, like <kbd>M-l</kbd> and
> <kbd>M-h</kbd>.

-   **<kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup> (`org-meta-return`):** Insert a new heading, item, or row.
    
    A new heading goes after the current subtree, also when point is at the
    beginning of the line.  With point at the beginning of a plain list item
    (see [Plain Lists](#plain-lists)), the new item is created *before* it.
    
    The line is not split when you use this command in the middle of it.
    If you want that, set `org-M-RET-may-split-line` to `t`.

-   **<kbd>C-RET</kbd> (`+org/insert-item-below`):** Insert a new heading of the same level at the end of the current
    subtree, and enter Insert state.  If the current heading has a TODO
    keyword, the new one gets one too.  In a list this command adds an item,
    in a table a row.

-   **<kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup> (`org-insert-todo-heading`):** Insert new TODO entry with same level as current heading.  See also
    the variable `org-treat-insert-todo-heading-as-state-change`.

-   **<kbd>C-S-RET</kbd> (`+org/insert-item-above`):** The same as <kbd>C-RET</kbd>, but above the current heading.

-   **<kbd>C-M-RET</kbd> (`org-insert-subheading`):** Insert a heading one level deeper.

-   **<kbd class="i" title="Insert state">TAB</kbd><sup>i</sup>, <kbd class="i" title="Insert state">S-TAB</kbd><sup>i</sup>:** On a headline in Insert state, demote or promote it by one level.

-   **<kbd>M-h</kbd> (`org-do-promote`), <kbd>M-l</kbd> (`org-do-demote`):** Promote or demote current heading by one level.
    
    When there is an active region&mdash;i.e., when Transient Mark mode is
    active&mdash;promotion and demotion work on all headlines in the region.
    To select a region of headlines, it is best to set mark at the beginning of the first
    headline, and point at the line just after the last headline to
    change.

-   **<kbd>M-H</kbd> (`org-promote-subtree`):** Promote the current subtree by one level.

-   **<kbd>M-L</kbd> (`org-demote-subtree`):** Demote the current subtree by one level.

-   **<kbd>M-k</kbd> (`org-move-subtree-up`):** Move subtree up, i.e., swap with previous subtree of same level.

-   **<kbd>M-j</kbd> (`org-move-subtree-down`):** Move subtree down, i.e., swap with next subtree of same level.

-   **<kbd>C-c @</kbd> (`org-mark-subtree`):** Mark the subtree at point.  Hitting it repeatedly marks subsequent
    subtrees of the same level as the marked subtree.

-   **<kbd>SPC m s d</kbd> (`org-cut-subtree`):** Kill subtree, i.e., remove it from the buffer but save in kill ring.
    With a numeric prefix argument N, kill N sequential subtrees.

-   **<kbd>C-c C-x M-w</kbd> (`org-copy-subtree`):** Copy subtree to kill ring.  With a numeric prefix argument N, copy
    the N sequential subtrees.

-   **<kbd>C-c C-x C-y</kbd> (`org-paste-subtree`):** Yank subtree from kill ring.  This does modify the level of the
    subtree to make sure the tree fits in nicely at the yank position.
    The yank level can also be specified with a numeric prefix argument,
    or by yanking after a headline marker like `****`.  With
    <kbd>SPC u</kbd> prefix, force inserting as a sibling.  With
    <kbd>SPC u SPC u</kbd> prefix argument, force inserting as a child.

-   **<kbd>p</kbd>, <kbd>P</kbd>:** The ordinary Evil commands paste a subtree as it is, below or above the
    current line, without adjusting its level.

-   **<kbd>SPC m s c</kbd> (`org-clone-subtree-with-time-shift`):** Clone a subtree by making a number of sibling copies of it.  You are
    prompted for the number of copies to make, and you can also specify
    whether any timestamps in the entry should be shifted.  This can be
    useful, for example, to create a number of tasks related to a series
    of lectures to prepare.  For more details, see the docstring of the
    command `org-clone-subtree-with-time-shift`.

-   **<kbd>SPC m r r</kbd> (`org-refile`):** Refile entry or region to a different location.  See [Refile and Copy](11-refiling-and-archiving.md#refile-and-copy).

-   **<kbd>SPC m s S</kbd> (`org-sort`):** Sort same-level entries.  When there is an active region, all
    entries in the region are sorted.  Otherwise, the children of the
    current headline are sorted.  The command prompts for the sorting
    method, which can be alphabetically, numerically, by time&mdash;first
    timestamp with active preferred, creation time, scheduled time,
    deadline time&mdash;by priority, by TODO keyword&mdash;in the sequence the
    keywords have been defined in the setup&mdash;or by the value of
    a property.  Reverse sorting is possible as well.  You can also
    supply your own function to extract the sorting key.  With
    a <kbd>SPC u</kbd> prefix, sorting is case-sensitive.

-   **<kbd>SPC m s n</kbd> (`org-narrow-to-subtree`):** Narrow buffer to current subtree.

-   **<kbd>C-x n b</kbd> (`org-narrow-to-block`):** Narrow buffer to current block.

-   **<kbd>SPC m s N</kbd> (`widen`):** Widen buffer to remove narrowing.

-   **<kbd>SPC m h</kbd> (`org-toggle-heading`):** Turn a normal line or plain list item into a headline&mdash;so that it
    becomes a subheading at its location.  Also turn a headline into
    a normal line by removing the stars.  If there is an active region,
    turn all lines in the region into headlines.  If the first line in
    the region was an item, turn only the item lines into headlines.
    Finally, if the first line is a headline, remove the stars from all
    headlines in the region.

Note that when point is inside a table (see [Tables](05-tables.md#tables)), the Meta-Cursor
keys have different functionality.


<a id="sparse-trees"></a>

## Sparse Trees

> **Doom:** Highlights also disappear when you press <kbd>ESC</kbd> in
> Normal state.  <kbd>z R</kbd> shows the whole document again.

An important feature of Org mode is the ability to construct *sparse
trees* for selected information in an outline tree, so that the entire
document is folded as much as possible, but the selected information
is made visible along with the headline structure above it<sup><a id="fnr.5" class="footref" href="25-footnotes.md#fn.5" role="doc-backlink">5</a></sup>.  Just try it out and you will see
immediately how it works.

Org mode contains several commands creating such trees, all of which can be accessed through a dispatcher:

-   **<kbd>SPC m s s</kbd> (`org-sparse-tree`):** This prompts for an extra key to select a sparse-tree creating
    command.

-   **<kbd>SPC m s s r</kbd> or <kbd>SPC m s s /</kbd> (`org-occur`):** Prompts for a regexp (see [Regular Expressions](19-miscellaneous.md#regular-expressions)) and shows a
    sparse tree with all matches.  If the match is in a headline, the
    headline is made visible.  If the match is in the body of an entry,
    the headline and body are made visible.  In order to provide minimal
    context, also the full hierarchy of headlines above the match is
    shown, as well as the headline following the match.  Each match is
    also highlighted; the highlights disappear when the buffer is
    changed by an editing command, or by pressing <kbd>C-c C-c</kbd><sup><a id="fnr.6" class="footref" href="25-footnotes.md#fn.6" role="doc-backlink">6</a></sup>.  When called with a
    <kbd>SPC u</kbd> prefix argument, previous highlights are kept, so
    several calls to this command can be stacked.

-   **<kbd>] e</kbd> or <kbd>M-g M-n</kbd> (`next-error`):** Jump to the next sparse tree match in this buffer.

-   **<kbd>[ e</kbd> or <kbd>M-g M-p</kbd> (`previous-error`):** Jump to the previous sparse tree match in this buffer.

For frequently used sparse trees for specific search strings, you can
use the variable `org-agenda-custom-commands` to define fast keyboard
access to specific sparse trees.  These commands will then be
accessible through the agenda dispatcher (see [The Agenda Dispatcher](13-agenda-views.md#the-agenda-dispatcher)).
For example:

```emacs-lisp
(setq org-agenda-custom-commands
      '(("f" occur-tree "FIXME")))
```

defines the key <kbd>f</kbd> as a shortcut for creating a sparse tree
matching the string `FIXME`.

The other sparse tree commands select headings based on TODO keywords,
tags, or properties and are discussed later in this manual.

To print a sparse tree, you can use the Emacs command
`ps-print-buffer-with-faces`, which does not print invisible parts of
the document.  Or you can use the command <kbd>SPC m e C-v</kbd> to
export only the visible part of the document and print the resulting
file.


<a id="plain-lists"></a>

## Plain Lists

> **Doom:** <kbd>C-RET</kbd> adds an item below the current one, with
> a checkbox if the current item has one.  In Insert state,
> <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> and <kbd class="i" title="Insert state">S-TAB</kbd><sup>i</sup> indent and outdent an item.
> <kbd>RET</kbd> toggles a checkbox.

Within an entry of the outline tree, hand-formatted lists can provide
additional structure.  They also provide a way to create lists of
checkboxes (see [Checkboxes](07-todo-items.md#checkboxes)).  Org supports editing such lists, and
every exporter (see [Exporting](15-exporting.md#exporting)) can parse and format them.

Org knows ordered lists, unordered lists, and description lists.

-   *Unordered* list items start with `-`, `+`, or `*`<sup><a id="fnr.7" class="footref" href="25-footnotes.md#fn.7" role="doc-backlink">7</a></sup> as bullets.

-   *Ordered* list items start with a numeral followed by either a
    period or a right parenthesis<sup><a id="fnr.8" class="footref" href="25-footnotes.md#fn.8" role="doc-backlink">8</a></sup>, such as `1.`
    or `1)`<sup><a id="fnr.9" class="footref" href="25-footnotes.md#fn.9" role="doc-backlink">9</a></sup> If you want a list to start with a different
    value&mdash;e.g., 20&mdash;start the text of the item with `[@20]`<sup><a id="fnr.10" class="footref" href="25-footnotes.md#fn.10" role="doc-backlink">10</a></sup>.
    Those constructs can be used in any item of the list in order to
    enforce a particular numbering.

-   *Description* list items are unordered list items, and contain the
    separator `::` to distinguish the description *term* from the
    description text.

Items belonging to the same list must have the same indentation on the
first line.  In particular, if an ordered list reaches number `10.`,
then the 2-digit numbers must be written left-aligned with the other
numbers in the list.  An item ends before the next line that has an
indentation less than or equal to its bullet/number.

A list ends whenever every item has ended, which means before any line
with an indentation less than or equal to that of the top-level items.
It also ends before two blank lines.  In that case, all items are
closed.  Here is an example:

```
* Lord of the Rings
My favorite scenes are (in this order)
1. The attack of the Rohirrim
2. Eowyn's fight with the witch king
   + this was already my favorite scene in the book
   + I really like Miranda Otto.
3. Peter Jackson being shot by Legolas
   - on DVD only
   He makes a really funny face when it happens.
8. [@8] <favorite scenes 4 to 8 are skipped for brevity>
But in the end, no individual scenes matter but the film as a whole.
Important actors in this film are:
- Elijah Wood :: He plays Frodo
- Sean Astin :: He plays Sam, Frodo's friend.  I still remember him
     very well from his role as Mikey Walsh in /The Goonies/.
```

Org supports these lists by tuning filling and wrapping commands to
deal with them correctly, and by exporting them properly (see
[Exporting](15-exporting.md#exporting)).  Since indentation is what governs the structure of these
lists, many structural constructs like `#+BEGIN_` blocks can be
indented to signal that they belong to a particular item.

If you find that using a different bullet for a sub-list&mdash;than that
used for the current list-level&mdash;improves readability, customize the
variable `org-list-demote-modify-bullet`.  To get a greater difference
of indentation between items and their sub-items, customize
`org-list-indent-offset`.

The following commands act on items when point is in the first line of
an item&mdash;the line with the bullet or number.  Some of them imply the
application of automatic rules to keep list structure intact.  If some
of these actions get in your way, configure `org-list-automatic-rules`
to disable them individually.

-   **<kbd>TAB</kbd> (`org-cycle`):** Items can be folded just like headline levels.  Normally this works
    only if point is on a plain list item.  For more details, see the
    variable `org-cycle-include-plain-lists`.  If this variable is set
    to `integrate`, plain list items are treated like low-level
    headlines.  The level of an item is then given by the indentation of
    the bullet/number.  Items are always subordinate to real headlines,
    however; the hierarchies remain completely separated.

-   **<kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup> (`org-insert-item`):** Insert new item at current level.  With a prefix argument, force a
    new heading (see [Structure Editing](#structure-editing)).
    If this command is executed *before the item&rsquo;s body*, the new item is
    created *before* the current one.

-   **<kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup>:** Insert a new item with a checkbox (see [Checkboxes](07-todo-items.md#checkboxes)).

-   **<kbd>C-S-k</kbd>, <kbd>C-S-j</kbd>:** Jump to the previous/next item in the current list, but only if
    `org-support-shift-select` is off<sup><a id="fnr.11" class="footref" href="25-footnotes.md#fn.11" role="doc-backlink">11</a></sup>.
    If not, you can still use paragraph jumping commands like
    <kbd>{</kbd> and <kbd>}</kbd> to quite similar effect.

-   **<kbd>M-k</kbd>, <kbd>M-j</kbd>:** Move the item including sub-items up/down<sup><a id="fnr.12" class="footref" href="25-footnotes.md#fn.12" role="doc-backlink">12</a></sup>, i.e., swap
    with previous/next item of same indentation.  If the list is
    ordered, renumbering is automatic.

-   **<kbd>M-h</kbd>, <kbd>M-l</kbd>:** Decrease/increase the indentation of an item, leaving children
    alone.

-   **<kbd>M-H</kbd>, <kbd>M-L</kbd>:** Decrease/increase the indentation of the item, including sub-items.
    Initially, the item tree is selected based on current indentation.
    When these commands are executed several times in direct succession,
    the initially selected region is used, even if the new indentation
    would imply a different hierarchy.  To use the new hierarchy, break
    the command chain by moving point.
    
    As a special case, using this command on the very first item of
    a list moves the whole list.  This behavior can be disabled by
    configuring `org-list-automatic-rules`.  The global indentation of
    a list has no influence on the text *after* the list.

-   **<kbd>C-c C-c</kbd>:** If there is a checkbox (see [Checkboxes](07-todo-items.md#checkboxes)) in the item line, toggle
    the state of the checkbox.  In any case, verify bullets and
    indentation consistency in the whole list.

-   **<kbd>SPC m -</kbd>:** Cycle the entire list level through the different itemize/enumerate
    bullets (`-`, `+`, `*`, `1.`, `1)`) or a subset of them, depending
    on `org-plain-list-ordered-item-terminator`, the type of list, and
    its indentation.  With a numeric prefix argument N, select the Nth
    bullet from this list.  If there is an active region when calling
    this, all lines are converted to list items.  With a prefix
    argument, the selected text is changed into a single item.  If the
    first line already was a list item, any item marker is removed from
    the list.  Finally, even without an active region, a normal line is
    converted into a list item.

-   **<kbd>SPC m h</kbd>:** Turn a plain list item into a headline&mdash;so that it becomes
    a subheading at its location.  See [Structure Editing](#structure-editing) for
    a detailed explanation.

-   **<kbd>C-c C-*</kbd>:** Turn the whole plain list into a subtree of the current heading.
    Checkboxes (see [Checkboxes](07-todo-items.md#checkboxes)) become `TODO` or `DONE` keywords when unchecked or checked, respectively.

-   **<kbd>C-S-h</kbd>, <kbd>C-S-l</kbd>:** This command also cycles bullet styles when point is on the bullet
    or anywhere in an item line, with details depending on
    `org-support-shift-select`.

-   **<kbd>SPC m s S</kbd>:** Sort the plain list.  Prompt for the sorting method: numerically,
    alphabetically, by time, or by custom function.


<a id="drawers"></a>

## Drawers

Sometimes you want to keep information associated with an entry, but
you do not normally want to see it.  For this, Org mode has *drawers*.
They can contain anything but a headline and another drawer.  Drawers
look like this:

```
** This is a headline
Still outside the drawer
:DRAWERNAME:
This is inside the drawer.
:END:
After the drawer.
```

You can interactively insert a drawer at point by calling
`org-insert-drawer`, which is bound to <kbd>C-c C-x d</kbd>.  With an
active region, this command puts the region inside the drawer.  With a
prefix argument, this command calls non-interactive function
`org-insert-property-drawer`, which creates a `PROPERTIES` drawer
right below the current headline.  Org mode uses this special drawer
for storing properties (see [Properties and Columns](09-properties-and-columns.md#properties-and-columns)).  You cannot use
it for anything else.

Completion over drawer keywords is also possible using
<kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup><sup><a id="fnr.13" class="footref" href="25-footnotes.md#fn.13" role="doc-backlink">13</a></sup>.

Visibility cycling (see [Visibility Cycling](#visibility-cycling)) on the headline hides and
shows the entry, but keeps the drawer collapsed to a single line.  In
order to look inside the drawer, you need to move point to the drawer
line and press <kbd>TAB</kbd> there.

You can also arrange for state change notes (see [Tracking TODO state changes](07-todo-items.md#tracking-todo-state-changes)) and clock times (see [Clocking Work Time](10-dates-and-times.md#clocking-work-time)) to be stored in
a `LOGBOOK` drawer.  If you want to store a quick note there,
similarly to state changes, use

-   **<kbd>C-c C-z</kbd>:** Add a time-stamped note to the `LOGBOOK` drawer.


<a id="blocks"></a>

## Blocks

Org mode uses `#+BEGIN` &hellip; `#+END` blocks for various purposes, from
including source code examples (see [Literal Examples](14-markup-for-rich-contents.md#literal-examples)) to capturing
time logging information (see [Clocking Work Time](10-dates-and-times.md#clocking-work-time)).  These blocks can
be folded and unfolded by pressing <kbd>TAB</kbd> in the `#+BEGIN`
line.  You can also get all blocks folded at startup by configuring
the variable `org-hide-block-startup` or on a per-file basis by using

```
#+STARTUP: hideblocks
#+STARTUP: nohideblocks
```

---

[← Introduction](03-introduction.md) · [Contents](README.md) · [Tables →](05-tables.md)
