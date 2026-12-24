<a id="refiling-and-archiving"></a>

# Refiling and Archiving

Once information is in the system, it may need to be moved around.
Org provides Refile, Copy and Archive commands for this.  Refile and
Copy helps with moving and copying outlines.  Archiving helps to keep
the system compact and fast.


<a id="refile-and-copy"></a>

## Refile and Copy

> **Doom:** Headlines down to level 3 in the current buffer and in all
> agenda files are targets, with the file name as part of the path.
> <kbd>SPC m r .</kbd> (`+org/refile-to-current-file`) refiles within this file,
> <kbd>SPC m r f</kbd> (`+org/refile-to-file`) to a file you choose, and
> <kbd>SPC m r c</kbd> (`+org/refile-to-running-clock`) to the clocked task.

When reviewing the captured data, you may want to refile or to copy
some of the entries into a different list, for example into a project.
Cutting, finding the right location, and then pasting the note is
cumbersome.  To simplify this process, you can use the following
special command:

-   **<kbd>SPC m r r</kbd> (`org-refile`):** Refile the entry or region at point.  This command offers possible
    locations for refiling the entry and lets you select one with
    completion.  The item (or all items in the region) is filed below
    the target heading as a sub-item.  Depending on
    `org-reverse-note-order`, it is either the first or last sub-item.
    
    In stock Org, all level 1 headlines in the current buffer are
    considered to be targets, but you can have more complex definitions
    across a number of files.  See the variable `org-refile-targets` for
    details.  If you would like to select a location via a
    file-path-like completion along the outline path, see the variables
    `org-refile-use-outline-path` and
    `org-outline-path-complete-in-steps`.  If you would like to be able
    to create new nodes as new parents for refiling on the fly, check
    the variable `org-refile-allow-creating-parent-nodes`.  When the
    variable `org-log-refile`<sup><a id="fnr.80" class="footref" href="25-footnotes.md#fn.80" role="doc-backlink">80</a></sup> is set, a
    timestamp or a note is recorded whenever an entry is refiled.

-   **<kbd>SPC u SPC m r r</kbd>:** Use the refile interface to jump to a heading.

-   **<kbd>SPC u SPC u SPC m r r</kbd> (`org-refile-goto-last-stored`):** Jump to the location where `org-refile` last moved a tree to.

-   **<kbd>2 SPC m r r</kbd>:** Refile as the child of the item currently being clocked.

-   **<kbd>3 SPC m r r</kbd>:** Refile and keep the entry in place.  Also see `org-refile-keep` to
    make this the default behavior, and beware that this may result in
    duplicated `ID` properties.

-   **<kbd>SPC u 0 SPC m r r</kbd> or <kbd>SPC u SPC u SPC u SPC m r r</kbd> (`org-refile-cache-clear`):** Clear the target cache.  Caching of refile targets can be turned on
    by setting `org-refile-use-cache`.  To make the command see new
    possible targets, you have to clear the cache with this command.

-   **<kbd>C-c M-w</kbd> (`org-refile-copy`):** Copying works like refiling, except that the original note is not
    deleted.

-   **<kbd>SPC m r R</kbd> (`org-refile-reverse`):** Works like refiling, except that it temporarily toggles how the
    value of `org-reverse-note-order` applies to the current buffer.  So
    if `org-refile` would append the entry as the last entry under the
    target header, `org-refile-reverse` will prepend it as the first
    entry, and vice versa.


<a id="archiving"></a>

## Archiving

When a project represented by a (sub)tree is finished, you may want to
move the tree out of the way and to stop it from contributing to the
agenda.  Archiving is important to keep your working files compact and
global searches like the construction of agenda views fast.

-   **<kbd>SPC m A</kbd> (`org-archive-subtree-default`):** Archive the current entry using the command specified in the
    variable `org-archive-default-command`.


<a id="moving-a-tree-to-an-archive-file"></a>

### Moving a tree to an archive file

The most common archiving action is to move a project tree to another
file, called the archive file.

-   **<kbd>C-c C-x C-s</kbd> or short <kbd>C-c $</kbd> (`org-archive-subtree`):** Archive the subtree starting at point position to the location given
    by `org-archive-location`.

-   **<kbd>SPC u C-c C-x C-s</kbd>:** Check if any direct children of the current headline could be moved
    to the archive.  To do this, check each subtree for open TODO
    entries.  If none is found, the command offers to move it to the
    archive location.  If point is *not* on a headline when this command
    is invoked, check level 1 trees.

-   **<kbd>SPC u SPC u C-c C-x C-s</kbd>:** As above, but check subtree for timestamps instead of TODO entries.
    The command offers to archive the subtree if it *does* contain
    a timestamp, and that timestamp is in the past.

The default archive location is a file in the same directory as the
current file, with the name derived by appending `_archive` to the
current file name.  You can also choose what heading to file archived
items under, with the possibility to add them to a datetree in a file.
For information and examples on how to specify the file and the
heading, see the documentation string of the variable
`org-archive-location`.

There is also an in-buffer option for setting this variable, for
example:

    #+ARCHIVE: %s_done::

If you would like to have a special archive location for a single
entry or a (sub)tree, give the entry an `ARCHIVE` property with the
location as the value (see [Properties and Columns](09-properties-and-columns.md#properties-and-columns)).

When a subtree is moved, it receives a number of special properties
that record context information like the file from where the entry
came, its outline path, the archiving time etc.  Configure the variable
`org-archive-save-context-info` to adjust the amount of information
added.

When `org-archive-subtree-save-file-p` is non-`nil`, save the target
archive buffer.


<a id="internal-archiving"></a>

### Internal archiving

If you want to just switch off&mdash;for agenda views&mdash;certain subtrees
without moving them to a different file, you can use the `ARCHIVE`
tag.

A headline that is marked with the `ARCHIVE` tag (see [Tags](08-tags.md#tags)) stays at
its location in the outline tree, but behaves in the following way:

-   It does not open when you attempt to do so with a visibility cycling
    command (see [Visibility Cycling](04-document-structure.md#visibility-cycling)).  You can force cycling archived
    subtrees with <kbd>C-c C-TAB</kbd>, or by setting the option
    `org-cycle-open-archived-trees`.  Also, normal outline commands, like
    `org-fold-show-all`, open archived subtrees.

-   During sparse tree construction (see [Sparse Trees](04-document-structure.md#sparse-trees)), matches in
    archived subtrees are not exposed, unless you configure the option
    `org-sparse-tree-open-archived-trees`.

-   During agenda view construction (see [Agenda Views](13-agenda-views.md#agenda-views)), the content of
    archived trees is ignored unless you configure the option
    `org-agenda-skip-archived-trees`, in which case these trees are
    always included.  In the agenda you can press <kbd>g D a</kbd> to get
    archives temporarily included.

-   Archived trees are not exported (see [Exporting](15-exporting.md#exporting)), only the headline
    is.  Configure the details using the variable
    `org-export-with-archived-trees`.

-   Archived trees are excluded from column view unless the variable
    `org-columns-skip-archived-trees` is configured to `nil`.

The following commands help manage the `ARCHIVE` tag:

-   **<kbd>SPC m s a</kbd> (`org-toggle-archive-tag`):** Toggle the archive tag for the current headline.  When the tag is
    set, the headline changes to a shadowed face, and the subtree below
    it is hidden.

-   **<kbd>SPC u SPC m s a</kbd>:** Check if any direct children of the current headline should be
    archived.  To do this, check each subtree for open TODO entries.  If
    none is found, the command offers to set the `ARCHIVE` tag for the
    child.  If point is *not* on a headline when this command is
    invoked, check the level 1 trees.

-   **<kbd>C-c C-TAB</kbd> (`org-cycle-force-archived`):** Cycle a tree even if it is tagged with `ARCHIVE`.

-   **<kbd>C-c C-x A</kbd> (`org-archive-to-archive-sibling`):** Move the current entry to the *Archive Sibling*.  This is a sibling
    of the entry with the heading `Archive` and the archive tag.  The
    entry becomes a child of that sibling and in this way retains a lot
    of its original context, including inherited tags and approximate
    position in the outline.

---

[← Dates and Times](10-dates-and-times.md) · [Contents](README.md) · [Capture and Attachments →](12-capture-and-attachments.md)
