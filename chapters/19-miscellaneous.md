<a id="miscellaneous-2"></a>

# Miscellaneous


<a id="completion"></a>

## Completion

> **Doom:** Suggestions pop up by themselves as you type.
> <kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup> asks for them, <kbd class="i" title="Insert state">C-n</kbd><sup>i</sup> and <kbd class="i" title="Insert state">C-p</kbd><sup>i</sup> move
> through the list.

Org has in-buffer completions.  Unlike minibuffer completions, which
are useful for quick command interactions, Org&rsquo;s in-buffer completions
are more suitable for content creation in Org documents.  Type one or
more letters and invoke the hot key to complete the text in-place.
Depending on the context and the keys, Org offers different types of
completions.  No minibuffer is involved.  Such mode-specific hot keys
have become an integral part of Emacs and Org provides several
shortcuts.

-   **<kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup>:** Complete word at point.
    -   At the beginning of an empty headline, complete TODO keywords.
    
    -   After `\`, complete TeX symbols supported by the exporter.
    
    -   After `:` in a headline, complete tags.  Org deduces the list of
        tags from the `TAGS` in-buffer option (see [Setting Tags](08-tags.md#setting-tags)), the
        variable `org-tag-alist`, or from all tags used in the current
        buffer.
    
    -   After `:` and not in a headline, complete property keys.  The list
        of keys is constructed dynamically from all keys used in the
        current buffer.
    
    -   After `[[`, complete link abbreviations (see [Link Abbreviations](06-hyperlinks.md#link-abbreviations)).
    
    -   After `[[*`, complete headlines in the current buffer so that they
        can be used in search links like: `[[*find this headline]]`
    
    -   After `#+`, complete the special keywords like `TYP_TODO` or
        file-specific `OPTIONS`.  After option keyword is complete,
        pressing <kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup> again inserts example settings for this
        keyword.
    
    -   After `STARTUP` keyword, complete startup items.
    
    -   When point is anywhere else, complete dictionary words using
        Ispell.


<a id="structure-templates"></a>

## Structure Templates

> **Doom:** You do not need Org Tempo.  Type `<s` in Insert state and press
> <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> to expand a snippet for a source block.  To wrap existing
> text, select it with <kbd>V</kbd> first.

With just a few keystrokes, it is possible to insert empty structural
blocks, such as `#+BEGIN_SRC` &hellip; `#+END_SRC`, or to wrap existing
text in such a block.

-   **<kbd>C-c C-,</kbd> (`org-insert-structure-template`):** Prompt for a type of block structure, and insert the block at point.
    If the region is active, it is wrapped in the block.  First prompts
    the user for keys, which are used to look up a structure type from
    the variable below.  If the key is <kbd>TAB</kbd>, <kbd>RET</kbd>,
    or <kbd>SPC</kbd>, the user is prompted to enter a block type.

Available structure types are defined in
`org-structure-template-alist`, see the docstring for adding or
changing values.

Org Tempo expands snippets to structures defined in
`org-structure-template-alist` and `org-tempo-keywords-alist`.  For
example, <kbd>&lt; s TAB</kbd> creates a code block.  Enable it by
customizing `org-modules` or add `(require 'org-tempo)` to your Emacs
init file<sup><a id="fnr.157" class="footref" href="25-footnotes.md#fn.157" role="doc-backlink">157</a></sup>.

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><kbd>a</kbd></td>
<td class="org-left"><code>#+BEGIN_EXPORT ascii</code> &hellip; <code>#+END_EXPORT</code></td>
</tr>

<tr>
<td class="org-left"><kbd>c</kbd></td>
<td class="org-left"><code>#+BEGIN_CENTER</code> &hellip; <code>#+END_CENTER</code></td>
</tr>

<tr>
<td class="org-left"><kbd>C</kbd></td>
<td class="org-left"><code>#+BEGIN_COMMENT</code> &hellip; <code>#+END_COMMENT</code></td>
</tr>

<tr>
<td class="org-left"><kbd>e</kbd></td>
<td class="org-left"><code>#+BEGIN_EXAMPLE</code> &hellip; <code>#+END_EXAMPLE</code></td>
</tr>

<tr>
<td class="org-left"><kbd>E</kbd></td>
<td class="org-left"><code>#+BEGIN_EXPORT</code> &hellip; <code>#+END_EXPORT</code></td>
</tr>

<tr>
<td class="org-left"><kbd>h</kbd></td>
<td class="org-left"><code>#+BEGIN_EXPORT html</code> &hellip; <code>#+END_EXPORT</code></td>
</tr>

<tr>
<td class="org-left"><kbd>l</kbd></td>
<td class="org-left"><code>#+BEGIN_EXPORT latex</code> &hellip; <code>#+END_EXPORT</code></td>
</tr>

<tr>
<td class="org-left"><kbd>q</kbd></td>
<td class="org-left"><code>#+BEGIN_QUOTE</code> &hellip; <code>#+END_QUOTE</code></td>
</tr>

<tr>
<td class="org-left"><kbd>s</kbd></td>
<td class="org-left"><code>#+BEGIN_SRC</code> &hellip; <code>#+END_SRC</code></td>
</tr>

<tr>
<td class="org-left"><kbd>v</kbd></td>
<td class="org-left"><code>#+BEGIN_VERSE</code> &hellip; <code>#+END_VERSE</code></td>
</tr>
</tbody>
</table>


<a id="speed-keys"></a>

## Speed Keys

> **Doom:** Speed keys work only in Insert state, because Evil uses the same
> letters in Normal state.  Most Doom users do not need them.

Single keystrokes can execute custom commands in an Org file when
point is on a headline.  Without the extra burden of a meta or
modifier key, Speed Keys can speed navigation or execute custom
commands.  Besides faster navigation, Speed Keys may come in handy on
small mobile devices that do not have full keyboards.  Speed Keys may
also work on TTY devices known for their problems when entering Emacs
key chords.

By default, Org has Speed Keys disabled.  To activate Speed Keys, set
the variable `org-use-speed-commands` to a non-`nil` value.  To
trigger a Speed Key, point must be at the beginning of an Org
headline, before any of the stars.

Org comes with a pre-defined list of Speed Keys.  To add or modify
Speed Keys, customize the option `org-speed-commands`.  For more
details, see the variable&rsquo;s docstring.  With Speed Keys activated,
<kbd>M-x org-speed-command-help</kbd>, or <kbd>?</kbd> when point is at the
beginning of an Org headline, shows currently active Speed Keys,
including the user-defined ones.


<a id="a-cleaner-outline-view"></a>

## A Cleaner Outline View

> **Doom:** Org Indent mode is on by default, so you already see the clean
> view.  To turn it off, set `org-startup-indented` to `nil`.

Org&rsquo;s outline, with its stars and lack of indents, can look cluttered
in short documents. For *book-like* long documents, the effect is not
as noticeable.  Org provides an alternate stars and indentation
scheme, as shown on the right in the following table.  It displays
only one star and indents text to line up with the heading:

```
* Top level headline             |    * Top level headline
** Second level                  |      * Second level
*** Third level                  |        * Third level
some text                        |          some text
*** Third level                  |        * Third level
more text                        |          more text
* Another top level headline     |    * Another top level headline
```

Org can achieve this in two ways, (1) by just displaying the buffer in
this way without changing it, or (2) by actually indenting every line
in the desired amount with hard spaces and hiding leading stars.


<a id="org-indent-mode"></a>

### Org Indent Mode

To display the buffer in the indented view, activate Org Indent minor
mode, using <kbd>M-x org-indent-mode</kbd>.  Text lines that are not
headlines are prefixed with virtual spaces to vertically align with
the headline text<sup><a id="fnr.158" class="footref" href="25-footnotes.md#fn.158" role="doc-backlink">158</a></sup>.

To make more horizontal space, the headlines are shifted by two
characters.  Configure `org-indent-indentation-per-level` variable for
a different number.

By default, Org Indent mode turns off `org-adapt-indentation` and does
hide leading stars by locally setting `org-hide-leading-stars` to `t`:
only one star on each headline is visible, the rest are masked with
the same font color as the background.  If you want to customize this
default behavior, see `org-indent-mode-turns-on-hiding-stars` and
`org-indent-mode-turns-off-org-adapt-indentation`.

To globally turn on Org Indent mode for all files, customize the
variable `org-startup-indented`.  To control it for individual files,
use `STARTUP` keyword as follows:

    #+STARTUP: indent
    #+STARTUP: noindent


<a id="hard-indentation"></a>

### Hard indentation

It is possible to use hard spaces to achieve the indentation instead,
if the bare ASCII file should have the indented look also outside
Emacs<sup><a id="fnr.159" class="footref" href="25-footnotes.md#fn.159" role="doc-backlink">159</a></sup>.  With Org&rsquo;s support, you have to indent all lines to
line up with the outline headers.  You would use these settings<sup><a id="fnr.160" class="footref" href="25-footnotes.md#fn.160" role="doc-backlink">160</a></sup>:

```emacs-lisp
(setq org-adapt-indentation t
      org-hide-leading-stars t
      org-odd-levels-only t)
```

-   ***Indentation of text below headlines* (`org-adapt-indentation`):** The first setting modifies paragraph filling, line wrapping, and
    structure editing commands to preserving or adapting the indentation
    as appropriate.

-   ***Hiding leading stars* (`org-hide-leading-stars`):** The second setting makes leading stars invisible by applying the
    face `org-hide` to them.  For per-file preference, use these file
    `STARTUP` options:
    
    ```
    #+STARTUP: hidestars
    #+STARTUP: showstars
    ```

-   ***Odd levels* (`org-odd-levels-only`):** The third setting makes Org use only odd levels, 1, 3, 5, &hellip;, in
    the outline to create more indentation.  On a per-file level,
    control this with:
    
    ```
    #+STARTUP: odd
    #+STARTUP: oddeven
    ```
    
    To convert a file between single and double stars layouts, use
    <kbd>M-x org-convert-to-odd-levels</kbd> and <kbd>M-x org-convert-to-oddeven-levels</kbd>.


<a id="execute-commands-in-the-active-region"></a>

## Execute commands in the active region

When in an Org buffer and the region is active, some commands will
apply to all the subtrees in the active region.  For example, hitting
<kbd>SPC m d s</kbd> when multiple headlines are within the active region will
successively prompt you for a new schedule date and time.  To disable
this, set the option `org-loop-over-headlines-in-active-region` to
non-`t`, activate the region and run the command normally.

`org-agenda-loop-over-headlines-in-active-region` is the equivalent
option of the agenda buffer, where you can also use [bulk editing of
selected entries](13-agenda-views.md#bulk-remote-editing-selected-entries).

Not all commands can loop in the active region and what subtrees or
headlines are considered can be refined: see the docstrings of these
options for more details.


<a id="dynamic-headline-numbering"></a>

## Dynamic Headline Numbering

The Org Num minor mode, toggled with <kbd>M-x org-num-mode</kbd>,
displays outline numbering on top of headlines.  It also updates it
automatically upon changes to the structure of the document.

By default, all headlines are numbered.  You can limit numbering to
specific headlines according to their level, tags, `COMMENT` keyword,
or `UNNUMBERED` property.  Set `org-num-max-level`,
`org-num-skip-tags`, `org-num-skip-commented`,
`org-num-skip-unnumbered`, or `org-num-skip-footnotes` accordingly.

If `org-num-skip-footnotes` is non-`nil`, footnotes sections (see
[Creating Footnotes](14-markup-for-rich-contents.md#creating-footnotes)) are not numbered either.

You can control how the numbering is displayed by setting
`org-num-face` and `org-num-format-function`.

You can also turn this mode globally for all Org files by setting the
option `org-startup-numerated` to `t`, or locally on a file by using
`#+startup: num`.


<a id="the-very-busy-kbd-c-c-c-c-key"></a>

## The Very Busy <kbd>C-c C-c</kbd> Key

> **Doom:** <kbd>RET</kbd> in Normal state is an even busier key.  It toggles
> TODO items and checkboxes, follows links and footnotes, opens the agenda for
> a timestamp, runs code blocks, clears table fields, updates statistics
> cookies and toggles images.

The <kbd>C-c C-c</kbd> key in Org serves many purposes depending on
the context.  It is probably the most over-worked, multipurpose key
combination in Org.  Its uses are well documented throughout this
manual, but here is a consolidated list for easy reference.

-   If column view (see [Column View](09-properties-and-columns.md#column-view)) is on, exit column view.

-   If any highlights shown in the buffer from the creation of a sparse
    tree, or from clock display, remove such highlights.

-   If point is in one of the special `KEYWORD` lines, scan the buffer
    for these lines and update the information.  Also reset the Org file
    cache used to temporarily store the contents of URLs used as values
    for keywords like `SETUPFILE`.

-   If point is inside a table, realign the table.

-   If point is on a `TBLFM` keyword, re-apply the formulas to the
    entire table.

-   If the current buffer is a capture buffer, close the note and file
    it.  With a prefix argument, also jump to the target location after
    saving the note.

-   If point is on a `<<<target>>>`, update radio targets and
    corresponding links in this buffer.

-   If point is on a property line or at the start or end of a property
    drawer, offer property commands.

-   If point is at a footnote reference, go to the corresponding
    definition, and *vice versa*.

-   If point is on a statistics cookie, update it.

-   If point is in a plain list item with a checkbox, toggle the status
    of the checkbox.

-   If point is on a numbered item in a plain list, renumber the ordered
    list.

-   If point is on the `#+BEGIN` line of a dynamic block, the block is
    updated.

-   If point is at a timestamp, fix the day name in the timestamp.


<a id="summary-of-in-buffer-settings"></a>

## Summary of In-Buffer Settings

In-buffer settings start with `#+`, followed by a keyword, a colon,
one or more spaces, and then a word for each setting.  Org accepts
multiple settings on the same line.  Org also accepts multiple lines
for a keyword.  This manual describes these settings throughout.  A
summary follows here.

<kbd>C-c C-c</kbd> activates any changes to the in-buffer settings.
Closing and reopening the Org file in Emacs also activates the
changes.

-   **`#+ARCHIVE: %s_done::`:** Sets the archive location of the agenda file.  The corresponding
    variable is `org-archive-location`.

-   **`#+CATEGORY`:** Sets the category of the agenda file, which applies to the entire
    document.

-   **`#+COLUMNS: %25ITEM ...`:** Set the default format for columns view.  This format applies when
    columns view is invoked in locations where no `COLUMNS` property
    applies.

-   **`#+CONSTANTS: name1=value1 ...`:** Set file-local values for constants that table formulas can use.
    This line sets the local variable
    `org-table-formula-constants-local`.  The global version of this
    variable is `org-table-formula-constants`.

-   **`#+FILETAGS: :tag1:tag2:tag3:`:** Set tags that all entries in the file inherit from, including the
    top-level entries.

-   **`#+LINK: linkword replace`:** Each line specifies one abbreviation for one link.  Use multiple
    `LINK` keywords for more, see [Link Abbreviations](06-hyperlinks.md#link-abbreviations).  The
    corresponding variable is `org-link-abbrev-alist`.

-   **`#+PRIORITIES: highest lowest default`:** This line sets the limits and the default for the priorities.  All
    three must be either letters A&ndash;Z or numbers 0&ndash;64.  The highest
    priority must have a lower ASCII number than the lowest priority.

-   **`#+PROPERTY: Property_Name Value`:** This line sets a default inheritance value for entries in the
    current buffer, most useful for specifying the allowed values of
    a property.

-   **`#+SETUPFILE: file`:** The setup file or a URL pointing to such file is for additional
    in-buffer settings.  Org loads this file and parses it for any
    settings in it when Org opens the main file.  If URL is
    specified, the contents are downloaded and stored in a temporary
    file cache.  <kbd>C-c C-c</kbd> on the settings line re-parses and
    re-loads the file, and also resets the temporary file cache.
    
    Org also parses and loads *in-buffer settings* from the setup file
    during normal exporting process.  Org parses the *in-buffer
    settings* as if it was included in the containing Org buffer.  The
    rest of the contents of setup file is ignored.
    
    To visit the setup file&mdash;not a URL&mdash;use <kbd>SPC m '</kbd> while point
    is on the line with the setup file name.

-   **`#+STARTUP:`:** Startup options Org uses when first visiting a file.
    
    The first set of options deals with the initial visibility of the
    outline tree.  The corresponding variable for global default
    settings is `org-startup-folded` with a default value of
    `showeverything`.
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>overview</code></td>
    <td class="org-left">Top-level headlines only.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>content</code></td>
    <td class="org-left">All headlines.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>showall</code></td>
    <td class="org-left">No folding on any entry.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>show2levels</code></td>
    <td class="org-left">Headline levels 1-2.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>show3levels</code></td>
    <td class="org-left">Headline levels 1-3.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>show4levels</code></td>
    <td class="org-left">Headline levels 1-4.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>show5levels</code></td>
    <td class="org-left">Headline levels 1-5.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>showeverything</code></td>
    <td class="org-left">Show even drawer contents.</td>
    </tr>
    </tbody>
    </table>
    
    Dynamic virtual indentation is controlled by the variable
    `org-startup-indented`<sup><a id="fnr.161" class="footref" href="25-footnotes.md#fn.161" role="doc-backlink">161</a></sup>.
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>indent</code></td>
    <td class="org-left">Start with Org Indent mode turned on.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>noindent</code></td>
    <td class="org-left">Start with Org Indent mode turned off.</td>
    </tr>
    </tbody>
    </table>
    
    Dynamic virtual numeration of headlines is controlled by the variable
    `org-startup-numerated`.
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>num</code></td>
    <td class="org-left">Start with Org num mode turned on.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nonum</code></td>
    <td class="org-left">Start with Org num mode turned off.</td>
    </tr>
    </tbody>
    </table>
    
    Aligns tables consistently upon visiting a file.  The
    corresponding variable is `org-startup-align-all-tables` with
    `nil` as default value.
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>align</code></td>
    <td class="org-left">Align all tables.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>noalign</code></td>
    <td class="org-left">Do not align tables on startup.</td>
    </tr>
    </tbody>
    </table>
    
    Shrink table columns with a width cookie.  The corresponding
    variable is `org-startup-shrink-all-tables` with `nil` as
    default value.
    
    When visiting a file, inline images can be automatically
    displayed.  The corresponding variable is
    `org-startup-with-inline-images`, with a default value `nil` to
    avoid delays when visiting a file.
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>inlineimages</code></td>
    <td class="org-left">Show inline images.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>noinlineimages</code></td>
    <td class="org-left">Do not show inline images on startup.</td>
    </tr>
    </tbody>
    </table>
    
    Bracket links in Org buffers are displayed hiding the link path and
    brackets.  For example, `[[https://orgmode.org][Org Website]]` is,
    by default, displayed as &ldquo;Org Website&rdquo;, hiding the link itself and
    just displaying its description.  Alternatively, the links can be
    displayed in full.  The corresponding variable is
    `org-link-descriptive`.
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>descriptivelinks</code></td>
    <td class="org-left">Hide path and brackets in links.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>literallinks</code></td>
    <td class="org-left">Do not hide anything.</td>
    </tr>
    </tbody>
    </table>
    
    Logging the closing and reopening of TODO items and clock
    intervals can be configured using these options (see variables
    `org-log-done`, `org-log-note-clock-out`, and `org-log-repeat`).
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>logdone</code></td>
    <td class="org-left">Record a timestamp when an item is marked as done.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>lognotedone</code></td>
    <td class="org-left">Record timestamp and a note when DONE.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nologdone</code></td>
    <td class="org-left">Do not record when items are marked as done.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>logrepeat</code></td>
    <td class="org-left">Record a time when reinstating a repeating item.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>lognoterepeat</code></td>
    <td class="org-left">Record a note when reinstating a repeating item.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nologrepeat</code></td>
    <td class="org-left">Do not record when reinstating repeating item.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>lognoteclock-out</code></td>
    <td class="org-left">Record a note when clocking out.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nolognoteclock-out</code></td>
    <td class="org-left">Do not record a note when clocking out.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>logreschedule</code></td>
    <td class="org-left">Record a timestamp when scheduling time changes.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>lognotereschedule</code></td>
    <td class="org-left">Record a note when scheduling time changes.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nologreschedule</code></td>
    <td class="org-left">Do not record when a scheduling date changes.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>logredeadline</code></td>
    <td class="org-left">Record a timestamp when deadline changes.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>lognoteredeadline</code></td>
    <td class="org-left">Record a note when deadline changes.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nologredeadline</code></td>
    <td class="org-left">Do not record when a deadline date changes.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>logrefile</code></td>
    <td class="org-left">Record a timestamp when refiling.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>lognoterefile</code></td>
    <td class="org-left">Record a note when refiling.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nologrefile</code></td>
    <td class="org-left">Do not record when refiling.</td>
    </tr>
    </tbody>
    </table>
    
    Here are the options for hiding leading stars in outline
    headings, and for indenting outlines.  The corresponding
    variables are `org-hide-leading-stars` and
    `org-odd-levels-only`, both with a default setting `nil`
    (meaning `showstars` and `oddeven`).
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>hidestars</code></td>
    <td class="org-left">Make all but one of the stars starting a headline invisible.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>showstars</code></td>
    <td class="org-left">Show all stars starting a headline.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>indent</code></td>
    <td class="org-left">Virtual indentation according to outline level.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>noindent</code></td>
    <td class="org-left">No virtual indentation according to outline level.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>odd</code></td>
    <td class="org-left">Allow only odd outline levels (1, 3, &hellip;).</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>oddeven</code></td>
    <td class="org-left">Allow all outline levels.</td>
    </tr>
    </tbody>
    </table>
    
    To turn on custom format overlays over timestamps (variables
    `org-display-custom-times` and
    `org-timestamp-custom-formats`), use:
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>customtime</code></td>
    <td class="org-left">Overlay custom time format.</td>
    </tr>
    </tbody>
    </table>
    
    The following options influence the table spreadsheet (variable
    `constants-unit-system`).
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>constcgs</code></td>
    <td class="org-left"><code>constants.el</code> should use the c-g-s unit system.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>constSI</code></td>
    <td class="org-left"><code>constants.el</code> should use the SI unit system.</td>
    </tr>
    </tbody>
    </table>
    
    To influence footnote settings, use the following keywords.  The
    corresponding variables are `org-footnote-define-inline`,
    `org-footnote-auto-label`, and `org-footnote-auto-adjust`.
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>fninline</code></td>
    <td class="org-left">Define footnotes inline.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>fnnoinline</code></td>
    <td class="org-left">Define footnotes in separate section.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>fnlocal</code></td>
    <td class="org-left">Define footnotes near first reference, but not inline.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>fnprompt</code></td>
    <td class="org-left">Prompt for footnote labels.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>fnauto</code></td>
    <td class="org-left">Create <code>[fn:1]</code>-like labels automatically (default).</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>fnconfirm</code></td>
    <td class="org-left">Offer automatic label for editing or confirmation.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>fnadjust</code></td>
    <td class="org-left">Automatically renumber and sort footnotes.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nofnadjust</code></td>
    <td class="org-left">Do not renumber and sort automatically.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>fnanon</code></td>
    <td class="org-left">Create anonymous footnotes with <code>org-footnote-new</code>.</td>
    </tr>
    </tbody>
    </table>
    
    To hide blocks or drawers on startup, use these keywords.  The
    corresponding variables are `org-hide-block-startup` and
    `org-hide-drawer-startup`.
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>hideblocks</code></td>
    <td class="org-left">Hide all begin/end blocks on startup.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nohideblocks</code></td>
    <td class="org-left">Do not hide blocks on startup.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>hidedrawers</code></td>
    <td class="org-left">Hide all begin/end blocks on startup.</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>nohidedrawers</code></td>
    <td class="org-left">Do not hide blocks on startup.</td>
    </tr>
    </tbody>
    </table>

The display of entities as UTF-8 characters is governed by the
variable `org-pretty-entities` and the keywords

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>entitiespretty</code></td>
<td class="org-left">Show entities as UTF-8 characters where possible.</td>
</tr>

<tr>
<td class="org-left"><code>entitiesplain</code></td>
<td class="org-left">Leave entities plain.</td>
</tr>
</tbody>
</table>

-   **`#+TAGS: TAG1(c1) TAG2(c2)`:** These lines (several such lines are allowed) specify the valid tags
    in this file, and (potentially) the corresponding *fast tag
    selection* keys.  The corresponding variable is `org-tag-alist`.

-   **`#+TODO:`, `#+SEQ_TODO:`, `#+TYP_TODO:`:** These lines set the TODO keywords and their interpretation in the
    current file.  The corresponding variable is `org-todo-keywords`.


<a id="regular-expressions"></a>

## Regular Expressions

Org, as an Emacs mode, makes use of Elisp regular expressions for
searching, matching and filtering.  Elisp regular expressions have a
somewhat different syntax then some common standards.  Most notably,
alternation is indicated using `\|` and matching groups are denoted by
`\(...\)`.  For example the string `home\|work` matches either `home`
or `work`.

For more information, see [Regular Expressions in Emacs](https://www.gnu.org/software/emacs/manual/html_node/emacs/Regexps.html).


<a id="org-syntax"></a>

## Org Syntax

A reference document providing a formal description of Org&rsquo;s syntax is
available as [a draft on Worg](https://orgmode.org/worg/org-syntax.html), initially written by Nicolas Goaziou.
It defines Org&rsquo;s core internal concepts such as &ldquo;headlines&rdquo;,
&ldquo;sections&rdquo;, &ldquo;affiliated keywords&rdquo;, &ldquo;(greater) elements&rdquo; and &ldquo;objects&rdquo;.
Each part of an Org document belongs to one of the previous
categories.

To explore the abstract structure of an Org buffer, run this in
a buffer:

    M-: (org-element-parse-buffer) <RET>

It outputs a list containing the buffer&rsquo;s content represented as an
abstract structure.  The export engine relies on the information
stored in this list.  Most interactive commands&mdash;e.g., for structure
editing&mdash;also rely on the syntactic meaning of the surrounding
context.

You can probe the syntax of your documents with the command

    M-x org-lint <RET>

It runs a number of checks to find common mistakes.  It then displays
their location in a dedicated buffer, along with a description and
a &ldquo;trust level&rdquo;, since false-positive are possible.  From there, you
can operate on the reports with the following keys:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><kbd>C-j</kbd>, <kbd>TAB</kbd></td>
<td class="org-left">Display the offending line</td>
</tr>

<tr>
<td class="org-left"><kbd>RET</kbd></td>
<td class="org-left">Move point to the offending line</td>
</tr>

<tr>
<td class="org-left"><kbd>g</kbd></td>
<td class="org-left">Check the document again</td>
</tr>

<tr>
<td class="org-left"><kbd>h</kbd></td>
<td class="org-left">Hide all reports from the same checker</td>
</tr>

<tr>
<td class="org-left"><kbd>i</kbd></td>
<td class="org-left">Also remove them from all subsequent checks</td>
</tr>

<tr>
<td class="org-left"><kbd>S</kbd></td>
<td class="org-left">Sort reports by the column at point</td>
</tr>
</tbody>
</table>


<a id="context-dependent-documentation"></a>

## Context Dependent Documentation

<kbd>C-c C-x I</kbd> in an Org file tries to open a suitable section
of the Org manual depending on the syntax at point.  For example,
using it on a headline displays &ldquo;Document Structure&rdquo; section.

<kbd>q</kbd> closes the Info window.


<a id="escape-character"></a>

## Escape Character

You may sometimes want to write text that looks like Org syntax, but
should really read as plain text.  Org may use a specific escape
character in some situations, i.e., a backslash in macros (see [Macro Replacement](15-exporting.md#macro-replacement)) and links (see [Link Format](06-hyperlinks.md#link-format)), or a comma in source and
example blocks (see [Literal Examples](14-markup-for-rich-contents.md#literal-examples)).  In the general case, however,
we suggest using the zero width space.  You can insert one with any
of the following:

    C-x 8 <RET> zero width space <RET>
    C-x 8 <RET> 200B <RET>

For example, in order to write `[[1,2]]` as-is in your document, you
may write instead

    [X[1,2]]

where `X` denotes the zero width space character.


<a id="code-evaluation-and-security-issues"></a>

## Code Evaluation and Security Issues

> **Doom:** `org-confirm-babel-evaluate` is `nil`, so code blocks run without
> confirmation.  See [Evaluating Code Blocks](18-working-with-source-code.md#evaluating-code-blocks).

Unlike plain text, running code comes with risk.  Each source code
block, in terms of risk, is equivalent to an executable file.  Org
therefore puts a few confirmation prompts by default.  This is to
alert the casual user from accidentally running untrusted code.

For users who do not run code blocks or write code regularly, Org&rsquo;s
default settings should suffice.  However, some users may want to
tweak the prompts for fewer interruptions.  To weigh the risks of
automatic execution of code blocks, here are some details about code
evaluation.

Org evaluates code in the following circumstances:

-   ***Source code blocks*:** Org evaluates source code blocks in an Org file during export.  Org
    also evaluates a source code block with the <kbd>C-c C-c</kbd> key
    chord.  Users exporting or running code blocks must load files only
    from trusted sources.  Be wary of customizing variables that remove
    or alter default security measures.
    
    <div class="defopt" id="org1bad395">
    <p>
    When <code>t</code>, Org prompts the user for confirmation before executing
    each code block.  When <code>nil</code>, Org executes code blocks without
    prompting the user for confirmation.  When this option is set to
    a custom function, Org invokes the function with these two
    arguments: the source code language and the body of the code block.
    The custom function must return either a <code>t</code> or <code>nil</code>, which
    determines if the user is prompted.  Each source code language can
    be handled separately through this function argument.
    </p>
    
    </div>
    
    For example, here is how to execute ditaa code blocks without
    prompting:
    
    ```emacs-lisp
    (defun my-org-confirm-babel-evaluate (lang body)
      (not (string= lang "ditaa")))  ;don't ask for ditaa
    (setq org-confirm-babel-evaluate #'my-org-confirm-babel-evaluate)
    ```

-   ***Following `shell` and `elisp` links*:** Org has two link types that can directly evaluate code (see
    [External Links](06-hyperlinks.md#external-links)).  Because such code is not visible, these links
    have a potential risk.  Org therefore prompts the user when it
    encounters such links.  The customization variables are:
    
    <div class="defopt" id="org125952c">
    <p>
    Function that prompts the user before executing a shell link.
    </p>
    
    </div>
    
    <div class="defopt" id="org58b1829">
    <p>
    Function that prompts the user before executing an Emacs Lisp link.
    </p>
    
    </div>

-   ***Formulas in tables*:** Formulas in tables (see [The Spreadsheet](05-tables.md#the-spreadsheet)) are code that is evaluated
    either by the Calc interpreter, or by the Emacs Lisp interpreter.


<a id="interaction-with-other-packages"></a>

## Interaction with Other Packages

Org&rsquo;s compatibility and the level of interaction with other Emacs
packages are documented here.


<a id="packages-that-org-cooperates-with"></a>

### Packages that Org cooperates with

-   **`calc.el` by Dave Gillespie:** Org uses the Calc package for implementing spreadsheet functionality
    in its tables (see [The Spreadsheet](05-tables.md#the-spreadsheet)).  Org also uses Calc for
    embedded calculations.  See [GNU Emacs Calc Manual](https://www.gnu.org/software/emacs/manual/html_node/calc/Embedded-Mode.html).

-   **`constants.el` by Carsten Dominik:** Org can use names for constants in formulas in tables.  Org can also
    use calculation suffixes for units, such as `M` for `Mega`.  For a
    standard collection of such constants, install the `constants`
    package.  Install version 2.0 of this package, available at
    <https://github.com/cdominik/constants-for-Emacs>.  Org checks if the
    function `constants-get` has been autoloaded.  Installation
    instructions are in the file `constants.el`.

-   **`cdlatex.el` by Carsten Dominik:** Org mode can make use of the CDLaTeX package to efficiently enter
    LaTeX fragments into Org files.  See [Using CDLaTeX to enter math](14-markup-for-rich-contents.md#using-cdlatex-to-enter-math).

-   **`imenu.el` by Ake Stenhoff and Lars Lindberg:** Imenu creates dynamic menus based on an index of items in a file.
    Org mode supports Imenu menus.  Enable it with a mode hook as
    follows:
    
    ```emacs-lisp
    (add-hook 'org-mode-hook
              (lambda () (imenu-add-to-menubar "Imenu")))
    ```
    
    By default the index is two levels deep&mdash;you can modify the
    depth using the option `org-imenu-depth`.
    
    Org activates Imenu support only in the buffers opened after loading
    Imenu library.  To enable Imenu support in an already opened Org
    buffer, reload Org.

-   **`speedbar.el` by Eric&nbsp;M.&nbsp;Ludlam:** Speedbar package creates a special Emacs frame for displaying files
    and index items in files.  Org mode supports Speedbar; users can
    drill into Org files directly from the Speedbar.  The <kbd>&lt;</kbd>
    in the Speedbar frame tweaks the agenda commands to that file or to
    a subtree.

-   **`table.el` by Takaaki Ota:** Complex ASCII tables with automatic line wrapping, column- and
    row-spanning, and alignment can be created using the Emacs table
    package by Takaaki Ota.  Org mode recognizes such tables and exports
    them properly.  <kbd>SPC m '</kbd> to edit these tables in a special
    buffer, much like Org&rsquo;s code blocks.  Because of interference with
    other Org mode functionality, Takaaki Ota tables cannot be edited
    directly in the Org buffer.
    -   **<kbd>SPC m '</kbd> (`org-edit-special`):** Edit a `table.el` table.  Works when point is in a `table.el`
        table.
    
    -   **<kbd>C-c ~</kbd> (`org-table-create-with-table.el`):** Insert a `table.el` table.  If there is already a table at point,
        this command converts it between the `table.el` format and the Org
        mode format.  See the documentation string of the command
        `org-convert-table` for the restrictions under which this is
        possible.


<a id="packages-that-conflict-with-org-mode"></a>

### Packages that conflict with Org mode

The original manual lists conflicts with shift-selection, CUA mode,
Viper, windmove, YASnippet and others.  You do not need its workarounds in
Doom:

-   **Shift-selection, CUA mode and windmove** compete with Org for
    Shift+arrow keys.  In Doom, Org&rsquo;s commands are on <kbd>C-S-h/j/k/l</kbd>,
    you select text in Visual state, and move between windows with
    <kbd>C-w</kbd> followed by <kbd>h/j/k/l</kbd>.
-   **Viper** is an older Vi emulation.  Doom uses Evil, together with the
    `evil-org` package, which adapts Evil to Org.
-   **YASnippet** is set up so that <kbd class="i" title="Insert state">TAB</kbd><sup>i</sup> expands snippets in Org
    buffers and otherwise does what Org expects.

If you add packages of your own that bind keys in Org buffers, test them
in a sandbox first (see [Feedback](03-introduction.md#feedback)).


<a id="using-org-on-a-tty"></a>

## Using Org on a TTY

Many terminals cannot send all key combinations, in particular Control or
Shift together with <kbd>RET</kbd>, letters with Control+Shift, and
<kbd>C-,</kbd>.  If a key does nothing, use an alternative:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">Key</th>
<th scope="col" class="org-left">Instead</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left"><kbd>C-RET</kbd>, <kbd>C-S-RET</kbd></td>
<td class="org-left"><kbd>A</kbd> then <kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup>; <kbd>o</kbd> in tables</td>
</tr>

<tr>
<td class="org-left"><kbd class="i" title="Insert state">M-S-RET</kbd><sup>i</sup></td>
<td class="org-left"><kbd class="i" title="Insert state">C-c C-x M</kbd><sup>i</sup></td>
</tr>

<tr>
<td class="org-left"><kbd>C-S-h</kbd>, <kbd>C-S-l</kbd></td>
<td class="org-left"><kbd>S-LEFT</kbd>, <kbd>S-RIGHT</kbd> or <kbd>C-c LEFT</kbd>, <kbd>C-c RIGHT</kbd></td>
</tr>

<tr>
<td class="org-left"><kbd>C-S-k</kbd>, <kbd>C-S-j</kbd></td>
<td class="org-left"><kbd>S-UP</kbd>, <kbd>S-DOWN</kbd> or <kbd>C-c UP</kbd>, <kbd>C-c DOWN</kbd></td>
</tr>

<tr>
<td class="org-left"><kbd>C-S-LEFT</kbd>, <kbd>C-S-RIGHT</kbd></td>
<td class="org-left"><kbd>C-c C-x LEFT</kbd>, <kbd>C-c C-x RIGHT</kbd></td>
</tr>

<tr>
<td class="org-left"><kbd>M-h</kbd>, <kbd>M-l</kbd></td>
<td class="org-left"><kbd>&lt; &lt;</kbd>, <kbd>&gt; &gt;</kbd></td>
</tr>

<tr>
<td class="org-left"><kbd>M-H</kbd>, <kbd>M-L</kbd></td>
<td class="org-left"><kbd>SPC m s h</kbd>, <kbd>SPC m s l</kbd></td>
</tr>

<tr>
<td class="org-left"><kbd>M-k</kbd>, <kbd>M-j</kbd></td>
<td class="org-left"><kbd>SPC m s k</kbd>, <kbd>SPC m s j</kbd></td>
</tr>

<tr>
<td class="org-left"><kbd>S-TAB</kbd></td>
<td class="org-left"><kbd>z A</kbd></td>
</tr>

<tr>
<td class="org-left"><kbd>C-c C-,</kbd></td>
<td class="org-left"><kbd>C-c C-x s</kbd></td>
</tr>
</tbody>
</table>

The replacements for <kbd>M-H</kbd>, <kbd>M-L</kbd>, <kbd>M-k</kbd> and
<kbd>M-j</kbd> work on headings only, not in tables or lists.  Changing
a date is often easier with <kbd>SPC m d t</kbd> on the timestamp.
Images and LaTeX previews need a graphical Emacs.


<a id="protocols-for-external-access"></a>

## Protocols for External Access

Org protocol is a tool to trigger custom actions in Emacs from
external applications.  Any application that supports calling external
programs with an URL as argument may be used with this functionality.
For example, you can configure bookmarks in your web browser to send a
link to the current page to Org and create a note from it using
capture (see [Capture](12-capture-and-attachments.md#capture)).  You can also create a bookmark that tells
Emacs to open the local source file of a remote website you are
browsing.

In order to use Org protocol from an application, you need to register
`org-protocol://` as a valid scheme-handler.  External calls are
passed to Emacs through the `emacsclient` command, so you also need to
ensure an Emacs server is running.  More precisely, when the
application calls

    emacsclient "org-protocol://PROTOCOL?key1=val1&key2=val2"

Emacs calls the handler associated to PROTOCOL with
argument `(:key1 val1 :key2 val2)`.

Org protocol comes with three predefined protocols, detailed in the
following sections.  Configure `org-protocol-protocol-alist` to define
your own.


<a id="the-store-link-protocol"></a>

### The `store-link` protocol

Using the `store-link` handler, you can copy links, to that they can
be inserted using <kbd>SPC m l l</kbd> or yanking.  More
precisely, the command

    emacsclient "org-protocol://store-link?url=URL&title=TITLE"

stores the following link:

    [[URL][TITLE]]

In addition, URL is pushed on the kill-ring for yanking.
You need to encode URL and TITLE if they contain
slashes, and probably quote those for the shell.

To use this feature from a browser, add a bookmark with an arbitrary
name, e.g., `Org: store-link` and enter this as *Location*:

```
javascript:location.href='org-protocol://store-link?' +
      new URLSearchParams({url:location.href, title:document.title});void(0);
```

Title is an optional parameter.  Another expression was recommended earlier:

```
javascript:location.href='org-protocol://store-link?url='+
      encodeURIComponent(location.href);void(0);
```

The latter form is compatible with older Org versions from 9.0 to 9.4.


<a id="the-capture-protocol"></a>

### The `capture` protocol

Activating the &ldquo;capture&rdquo; handler pops up a `Capture` buffer in Emacs,
using a capture template.

    emacsclient "org-protocol://capture?template=X&url=URL&title=TITLE&body=BODY"

To use this feature, add a bookmark with an arbitrary name, e.g.,
`Org: capture`, and enter this as `Location`:

```
javascript:location.href='org-protocol://capture?' +
      new URLSearchParams({
            template: 'x', url: window.location.href,
            title: document.title, body: window.getSelection()});
      void(0);
```

You might have seen another expression:

```
javascript:location.href='org-protocol://capture?template=x'+
      '&url='+encodeURIComponent(window.location.href)+
      '&title='+encodeURIComponent(document.title)+
      '&body='+encodeURIComponent(window.getSelection());void(0);
```

It is a bit more cluttered than the former one, but it is compatible
with previous Org versions 9.0-9.4.  In these versions encoding of
space as &ldquo;+&rdquo; character was not supported by URI decoder.

The capture template to be used can be specified in the bookmark (like
`X` above).  If unspecified, the template key is set in the variable
`org-protocol-default-template-key`.  The following template
placeholders are available:

```
%:link          The URL
%:description   The webpage title
%:annotation    Equivalent to [[%:link][%:description]]
%i              The selected text
```


<a id="the-open-source-protocol"></a>

### The `open-source` protocol

The `open-source` handler is designed to help with editing local
sources when reading a document.  To that effect, you can use
a bookmark with the following location:

```
javascript:location.href='org-protocol://open-source?url='+
      encodeURIComponent(location.href);void(0)
```

The variable `org-protocol-project-alist` maps URLs to local file
names, by stripping URL parameters from the end and replacing the
`:base-url` with `:working-directory` and `:online-suffix` with
`:working-suffix`.  For example, assuming you own a local copy of
`https://orgmode.org/worg/` contents at `/home/user/worg`, you can set
`org-protocol-project-alist` to the following

```emacs-lisp
(setq org-protocol-project-alist
      '(("Worg"
         :base-url "https://orgmode.org/worg/"
         :working-directory "/home/user/worg/"
         :online-suffix ".html"
         :working-suffix ".org")))
```

If you are now browsing
`https://orgmode.org/worg/org-contrib/org-protocol.html` and find
a typo or have an idea about how to enhance the documentation, simply
click the bookmark and start editing.

However, such mapping may not always yield the desired results.
Suppose you maintain an online store located at `https://example.com/`.
The local sources reside in `/home/user/example/`.  It is common
practice to serve all products in such a store through one file and
rewrite URLs that do not match an existing file on the server.  That
way, a request to `https://example.com/print/posters.html` might be
rewritten on the server to something like
`https://example.com/shop/products.php/posters.html.php`.  The
`open-source` handler probably cannot find a file named
`/home/user/example/print/posters.html.php` and fails.

Such an entry in `org-protocol-project-alist` may hold an additional
property `:rewrites`.  This property is a list of cons cells, each of
which maps a regular expression to a path relative to the
`:working-directory`.

Now map the URL to the path `/home/user/example/products.php` by
adding `:rewrites` rules like this:

```emacs-lisp
(setq org-protocol-project-alist
      '(("example.com"
         :base-url "https://example.com/"
         :working-directory "/home/user/example/"
         :online-suffix ".php"
         :working-suffix ".php"
         :rewrites (("example.com/print/" . "products.php")
                    ("example.com/$" . "index.php")))))
```

Since `example.com/$` is used as a regular expression, it maps
`https://example.com/`, `https://www.example.com/` and similar to
`/home/user/example/index.php`.

The `:rewrites` rules are searched as a last resort if and only if no
existing file name is matched.

Two functions can help you filling `org-protocol-project-alist` with
valid contents: `org-protocol-create` and
`org-protocol-create-for-org`.  The latter is of use if you&rsquo;re editing
an Org file that is part of a publishing project.


<a id="org-crypt"></a>

## Org Crypt

> **Doom:** Enable the `+crypt` flag (see [Installation](03-introduction.md#installation)) instead of the setup
> code below.

Org Crypt encrypts the text of an entry, but not the headline, or
properties.  Behind the scene, it uses the [Emacs EasyPG Library](https://www.gnu.org/software/emacs/manual/html_node/epa/) to
encrypt and decrypt files, and EasyPG needs a correct [GnuPG](https://www.gnu.org/software/emacs/manual/html_node/gnupg/) setup.

Any text below a headline that has a `crypt` tag is automatically
encrypted when the file is saved.  To use a different tag, customize
the `org-crypt-tag-matcher` setting.

Here is a suggestion for Org Crypt settings in Emacs init file:

```emacs-lisp
(require 'org-crypt)
(org-crypt-use-before-save-magic)
(setq org-tags-exclude-from-inheritance '("crypt"))

(setq org-crypt-key nil)
;; GPG key to use for encryption.
;; nil means  use symmetric encryption unconditionally.
;; "" means use symmetric encryption unless heading sets CRYPTKEY property.

(setq auto-save-default nil)
;; Auto-saving does not cooperate with org-crypt.el: so you need to
;; turn it off if you plan to use org-crypt.el quite often.  Otherwise,
;; you'll get an (annoying) message each time you start Org.

;; To turn it off only locally, you can insert this:
;;
;; # -*- buffer-auto-save-file-name: nil; -*-
```

It&rsquo;s possible to use different keys for different headings by
specifying the respective key as property `CRYPTKEY`, e.g.:

```
* Totally secret :crypt:
  :PROPERTIES:
  :CRYPTKEY: 0x0123456789012345678901234567890123456789
  :END:
```

Note that the `CRYPTKEY` property is only effective when
`org-crypt-key` is non-`nil`.  If `org-crypt-key` is `nil`, Org uses
symmetric encryption unconditionally.

Excluding the `crypt` tag from inheritance prevents already encrypted
text from being encrypted again.


<a id="org-mobile"></a>

## Org Mobile

Org Mobile is a protocol for synchronizing Org files between Emacs and
other applications, e.g., on mobile devices.  It enables offline-views
and capture support for an Org mode system that is rooted on a &ldquo;real&rdquo;
computer.  The external application can also record changes to
existing entries.

This appendix describes Org&rsquo;s support for agenda view formats
compatible with Org Mobile.  It also describes synchronizing changes,
such as to notes, between the mobile application and the computer.

To change tags and TODO states in the mobile application, first
customize the variables `org-todo-keywords`, `org-tag-alist` and
`org-tag-persistent-alist`.  These should cover all the important tags
and TODO keywords, even if Org files use only some of them.  Though
the mobile application is expected to support in-buffer settings, it
is required to understand TODO states *sets* (see [Setting up keywords for individual files](07-todo-items.md#setting-up-keywords-for-individual-files)) and *mutually exclusive* tags (see [Setting Tags](08-tags.md#setting-tags)) only for those set in these variables.


<a id="setting-up-the-staging-area"></a>

### Setting up the staging area

The mobile application needs access to a file directory on
a server<sup><a id="fnr.162" class="footref" href="25-footnotes.md#fn.162" role="doc-backlink">162</a></sup> to interact with Emacs.  Pass its location through
the `org-mobile-directory` variable.  If you can mount that directory
locally just set the variable to point to that directory:

```emacs-lisp
(setq org-mobile-directory "~/orgmobile/")
```

Alternatively, by using TRAMP (see [TRAMP User Manual](https://www.gnu.org/software/emacs/manual/html_node/tramp/)),
`org-mobile-directory` may point to a remote directory accessible
through, for example, SSH, SCP, or DAVS:

```emacs-lisp
(setq org-mobile-directory "/davs:user@remote.host:/org/webdav/")
```

With a public server, consider encrypting the files.  Org also
requires OpenSSL installed on the local computer.  To turn on
encryption, set the same password in the mobile application and in
Emacs.  Set the password in the variable
`org-mobile-use-encryption`<sup><a id="fnr.163" class="footref" href="25-footnotes.md#fn.163" role="doc-backlink">163</a></sup>.  Note that even after the mobile application encrypts the
file contents, the file name remains visible on the file systems of
the local computer, the server, and the mobile device.


<a id="pushing-to-the-mobile-application"></a>

### Pushing to the mobile application

The command `org-mobile-push` copies files listed in
`org-mobile-files` into the staging area.  Files include agenda files
(as listed in `org-agenda-files`).  Customize `org-mobile-files` to
add other files.  File names are staged with paths relative to
`org-directory`, so all files should be inside this directory<sup><a id="fnr.164" class="footref" href="25-footnotes.md#fn.164" role="doc-backlink">164</a></sup>.

Push creates a special Org file `agendas.org` with custom agenda views
defined by the user<sup><a id="fnr.165" class="footref" href="25-footnotes.md#fn.165" role="doc-backlink">165</a></sup>.

Finally, Org writes the file `index.org`, containing links to other
files.  The mobile application reads this file first from the server
to determine what other files to download for agendas.  For faster
downloads, it is expected to only read files whose checksums<sup><a id="fnr.166" class="footref" href="25-footnotes.md#fn.166" role="doc-backlink">166</a></sup>  have
changed.


<a id="pulling-from-the-mobile-application"></a>

### Pulling from the mobile application

The command `org-mobile-pull` synchronizes changes with the server.
More specifically, it first pulls the Org files for viewing.  It then
appends captured entries and pointers to flagged or changed entries to
the file `mobileorg.org` on the server.  Org ultimately integrates its
data in an inbox file format, through the following steps:

1.  Org moves all entries found in `mobileorg.org`<sup><a id="fnr.167" class="footref" href="25-footnotes.md#fn.167" role="doc-backlink">167</a></sup> and appends them to the file
    pointed to by the variable `org-mobile-inbox-for-pull`.  It should
    reside neither in the staging area nor on the server.  Each
    captured entry and each editing event is a top-level entry in the
    inbox file.

2.  After moving the entries, Org processes changes to the shared
    files.  Some of them are applied directly and without user
    interaction.  Examples include changes to tags, TODO state,
    headline and body text.  Entries requiring further action are
    tagged as `FLAGGED`.  Org marks entries with problems with an error
    message in the inbox.  They have to be resolved manually.

3.  Org generates an agenda view for flagged entries for user
    intervention to clean up.  For notes stored in flagged entries, Org
    displays them in the echo area when point is on the corresponding
    agenda item.
    -   **<kbd>?</kbd>:** Pressing <kbd>?</kbd> displays the entire flagged note in another
        window.  Org also pushes it to the kill ring.  To store flagged
        note as a normal note, use <kbd>? z C-y C-c C-c</kbd>.  Pressing
        <kbd>?</kbd> twice does these things: first it removes the
        `FLAGGED` tag; second, it removes the flagged note from the
        property drawer; third, it signals that manual editing of the
        flagged entry is now finished.

From the agenda dispatcher, <kbd>?</kbd> returns to the view to finish
processing flagged entries.  Note that these entries may not be the
most recent since the mobile application searches files that were last
pulled.  To get an updated agenda view with changes since the last
pull, pull again.


<a id="drag-and-drop-yank-media"></a>

## Drag and Drop & `yank-media`

Org mode supports drag and drop (DnD) of files.  By default, Org asks
the user what must be done with the dropped file: attach it, insert
`file:` link, or open the file.  Customize `org-yank-dnd-method` to
set the default DnD action.

When DnD method is &ldquo;attach&rdquo;, Org mode first consults DnD metadata to
decide the attach method.  For example, when file/files are dragged
from a file manager, Org may attach by copying or by moving.

If Org cannot figure out which attachment method to use from the
metadata, it defaults to `org-yank-dnd-default-attach-method` <sup><a id="fnr.168" class="footref" href="25-footnotes.md#fn.168" role="doc-backlink">168</a></sup>

Starting from Emacs 29, Org mode supports `yank-media` command to yank
images from the clipboard, files from a file manager and tables copied
from LibreOffice Calc documents.

When yanking images from clipboard, Org saves the image on disk and
inserts the image link to Org buffer.  Images can be saved as
attachments to heading (default), to a globally defined directory, or
to a directory returned by a function call.  The save location is
controlled by `org-yank-image-save-method`.

The yanked images are saved under automatically generated name.  You
can customize `org-yank-image-file-name-function` to make Org query
the image names or change the naming scheme.

When yanking files copied from a file manager, Org respects the value
of `org-yank-dnd-method`.  Image files pasted this way also respect
the value of `org-yank-image-save-method` when the action to perform
is `attach`.

Tables copied from LibreOffice Calc documents are yanked as Org
tables.


<a id="repeating-commands"></a>

## Repeating commands

> **Doom:** `repeat-mode` is off by default.  If you turn it on, it only reacts to
> the stock keys listed here, not to Doom&rsquo;s <kbd>] ]</kbd> and similar keys.

When `repeat-mode` is turned on, headline motion commands, link and
block navigation commands by only pressing a single key.  For example,
instead of typing <kbd>C-c C-n</kbd> repeatedly, you can just type
<kbd>C-c C-n n n n p u ...</kbd> to move to different headlines.  When
a key not in the map is pressed, it exits `repeat-mode` and the
command corresponding to the key is executed (see the
[Emacs user manual](https://www.gnu.org/software/emacs/manual/html_node/emacs/Repeating.html) for more details).

By default, the following commands are made repeatable in separate
keymaps.

`org-navigation-repeat-map`:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">Command</th>
<th scope="col" class="org-left">Key binding</th>
<th scope="col" class="org-left">Repeat key</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left"><code>org-next-visible-heading</code></td>
<td class="org-left"><kbd>C-c C-n</kbd></td>
<td class="org-left"><kbd>n</kbd></td>
</tr>

<tr>
<td class="org-left"><code>org-previous-visible-heading</code></td>
<td class="org-left"><kbd>C-c C-p</kbd></td>
<td class="org-left"><kbd>p</kbd></td>
</tr>

<tr>
<td class="org-left"><code>org-forward-heading-same-level</code></td>
<td class="org-left"><kbd>C-c C-f</kbd></td>
<td class="org-left"><kbd>f</kbd></td>
</tr>

<tr>
<td class="org-left"><code>org-backward-heading-same-level</code></td>
<td class="org-left"><kbd>C-c C-b</kbd></td>
<td class="org-left"><kbd>b</kbd></td>
</tr>

<tr>
<td class="org-left"><code>org-up-heading</code></td>
<td class="org-left"><kbd>C-c C-u</kbd></td>
<td class="org-left"><kbd>u</kbd></td>
</tr>
</tbody>
</table>

`org-block-navigation-repeat-map`:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">Command</th>
<th scope="col" class="org-left">Key binding</th>
<th scope="col" class="org-left">Repeat key</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left"><code>org-next-block</code></td>
<td class="org-left"><kbd>C-c M-f</kbd></td>
<td class="org-left"><kbd>f</kbd></td>
</tr>

<tr>
<td class="org-left"><code>org-previous-block</code></td>
<td class="org-left"><kbd>C-c M-b</kbd></td>
<td class="org-left"><kbd>b</kbd></td>
</tr>
</tbody>
</table>

`org-link-navigation-repeat-map`:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">Command</th>
<th scope="col" class="org-left">Key binding</th>
<th scope="col" class="org-left">Repeat key</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left"><code>org-next-link</code></td>
<td class="org-left"><kbd>C-c C-x C-n</kbd></td>
<td class="org-left"><kbd>n</kbd></td>
</tr>

<tr>
<td class="org-left"><code>org-previous-link</code></td>
<td class="org-left"><kbd>C-c C-x C-p</kbd></td>
<td class="org-left"><kbd>p</kbd></td>
</tr>
</tbody>
</table>

---

[← Working with Source Code](18-working-with-source-code.md) · [Contents](README.md) · [Hacking →](20-hacking.md)
