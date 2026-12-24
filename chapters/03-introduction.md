<a id="introduction"></a>

# Introduction


<a id="summary"></a>

## Summary

Org mode is an authoring tool and a TODO list manager for GNU Emacs.
It relies on a lightweight plain-text markup language used in files
with the `.org` extension.

Authoring Org files is best supported by Emacs, but you can view,
understand, and change them with any text editor.

As an authoring tool, Org helps you write structured documents and
provides exporting facilities.  Org files can also be used for literate
programming and reproducible research.  As a TODO list manager, Org
helps you organize your tasks in a flexible way, from daily needs to
detailed project planning, allowing logging, multiple views of your
tasks, exporting your agendas, etc.

Org mode is implemented on top of Outline mode, which makes it
possible to keep the content of large files well-structured.
Visibility cycling and structure editing help you work with the tree.
Tables are easily created with a built-in table editor.  Plain text
URL-like links connect to websites, emails, Usenet messages, BBDB
entries, and any files related to the projects.

Org develops organizational tasks around note files that contain
lists or information about projects as plain text.  Project planning
and task management make use of metadata, which is part of an outline
node.  Based on this data, specific entries can be extracted via
queries to create dynamic *agenda views* that also integrate the Emacs
calendar and diary.  Org can be used to implement many different
project planning schemes, such as David Allen&rsquo;s GTD system.

Org files can serve as a single-source authoring system with export to
many different formats such as HTML, LaTeX, Open Document, and
Markdown.  New export backends can be derived from existing ones, or
defined from scratch.

Org files can include source code blocks, which makes Org uniquely
suited for authoring technical documents with code examples.  Org
source code blocks are fully functional; they can be evaluated in
place and their results can be captured in the file.  This makes it
possible to create a single-file reproducible research compendium.

Org keeps simple things simple.  When first fired up, it should feel
like a straightforward, easy-to-use outliner.  Complexity is not
imposed, but a large amount of functionality is available when needed.
Org is a toolbox.  Many users actually run only a&mdash;very
personal&mdash;fraction of Org&rsquo;s capabilities, and know that there is more
whenever they need it.

All of this is achieved with strictly plain text files, the most
portable and future-proof file format.  Org runs in Emacs.  Emacs is
one of the most widely ported programs, so that Org mode is available
on every major platform.

There is a website for Org which provides links to the newest version
of Org, as well as additional information, frequently asked questions
(FAQ), links to tutorials, etc.  This page is located at
<https://orgmode.org>.

An earlier version (7.3) of this manual was available as a paperback
book from the Network Theory Ltd. publishing company, which closed
in 2009.


<a id="installation"></a>

## Installation

Doom installs its own copy of Org, newer than the one built into Emacs.
You only need the `org` line in the `:lang` section of `init.el`, which is
there by default.  Open the file with <kbd>SPC f p</kbd>:

```emacs-lisp
(doom! :lang
       org)
```

After changing `init.el`, run `doom sync` in a shell and restart Emacs.
Optional features are switched on with flags, for example
`(org +roam +crypt)`.  Among others there are:

-   **`+roam`:** Org-roam, a network of linked notes
-   **`+crypt`:** encryption of entries (see [Org Crypt](19-miscellaneous.md#org-crypt))
-   **`+gnuplot`:** plotting of tables (see [Org Plot](05-tables.md#org-plot))
-   **`+dragndrop`:** images and files by drag and drop
-   **`+pretty`:** nicer bullets and symbols

<kbd>SPC h d m</kbd> (`doom/help-modules`) shows the documentation of
a module with all its flags.

Do not install Org with `package-install` or from Git by hand.  Two
versions of Org in one Emacs lead to confusing errors.  To update it, run
`doom upgrade`.


<a id="activation"></a>

## Activation

There is nothing to activate.  Files with the `.org` extension use Org
mode, and the three commands that ought to be accessible anywhere in
Emacs already have global keys:

-   **<kbd>SPC n l</kbd> (`org-store-link`):** Store a link to this place.
-   **<kbd>SPC n a</kbd> (`org-agenda`):** Open the agenda dispatcher.
-   **<kbd>SPC X</kbd>, <kbd>SPC n n</kbd> (`org-capture`):** Capture a note
    or task.

To turn on Org mode in a file that does not have the extension `.org`,
make the first line of a file look like this:

    MY PROJECTS    -*- mode: org; -*-

which selects Org mode for this buffer no matter what the file&rsquo;s name
is.  See also the variable `org-insert-mode-line-in-empty-file`.

Many commands in Org work on the region if the region is *active*, that
is, in Visual state.  Select with <kbd>v</kbd> or <kbd>V</kbd> first, then
run the command.


<a id="where-settings-go"></a>

### Where settings go

This manual often says &ldquo;add this to your init file&rdquo; or shows a `setq`.  In
Doom, put it into `config.el` (<kbd>SPC f p</kbd>), inside an `after!` block.
Outside of it, Doom&rsquo;s own defaults may overwrite your value:

```emacs-lisp
(after! org
  (setq org-log-done 'time))
```

The exceptions are `org-directory` and `org-roam-directory`, which must be
set before Org loads, so they go outside.  Agenda-only variables also work
in `(after! org ...)`.

Where the manual binds a key with `define-key` or `global-set-key`, use
Doom&rsquo;s `map!` instead:

```emacs-lisp
(map! :after org
      :map org-mode-map
      :localleader
      "z" #'org-toggle-comment)   ; now SPC m z
```

Apply changes with <kbd>SPC h r r</kbd> (`doom/reload`) or by restarting
Emacs.  Avoid the Customize interface (`M-x customize`): it saves values in
another file, where they are easy to forget.

Doom changes a number of Org&rsquo;s defaults.  Where the text describes
a default, check [Settings that Doom changes](22-settings-that-doom-changes.md#settings-that-doom-changes).


<a id="feedback"></a>

## Feedback

If a key or a remark about Doom in this adaptation is wrong, report it to
the repository you got the manual from, not to the Org developers.

For a problem with Org itself, first find out whether Doom causes it.
Doom has a sandbox for this: <kbd>SPC h E</kbd> (`doom/sandbox`) starts
a separate Emacs, with only the parts of the configuration you choose,
including plain Emacs.

-   If the problem occurs only with Doom, see Doom&rsquo;s
    [documentation](https://docs.doomemacs.org/latest/) on how to report it.
-   If it also occurs in plain Emacs with the latest Org, write to the Org
    mailing list <mailto:emacs-orgmode@gnu.org>.  The
    [original manual](https://orgmode.org/manual/Feedback.html) explains what a
    good report contains.

Useful information for either report: <kbd>SPC h d v</kbd> (`doom/version`),
<kbd>M-x org-version</kbd>, and a backtrace.  To get one, turn on debugging
with <kbd>SPC h d d</kbd> (`doom-debug-mode`), and repeat what
caused the error.


<a id="typesetting-conventions-used-in-this-manual"></a>

## Typesetting Conventions Used in this Manual


<a id="todo-keywords-tags-properties-etc"></a>

### TODO keywords, tags, properties, etc.

Org uses various syntactic elements: TODO keywords, tags, property
names, keywords, blocks, etc.  In this manual we use the following
conventions:

-   **`TODO`, `WAITING`:** TODO keywords are written with all capitals, even if they are
    user-defined.

-   **`boss`, `ARCHIVE`:** Tags are case-sensitive.  User-defined tags are usually written in
    lowercase; built-in tags with special meaning are written as they
    should appear in the document, usually with all capitals.

-   **`Release`, `PRIORITY`:** User-defined properties are capitalized; built-in properties with
    special meaning are written with all capitals.

-   **`TITLE`, `BEGIN` &hellip; `END`:** Keywords and blocks are written in uppercase to enhance their
    readability, but you can use lowercase in your Org files.


<a id="key-bindings-and-commands"></a>

### Key bindings and commands

Plain keys such as <kbd>SPC m t</kbd> are pressed in **Normal** state.
Keys marked <kbd class="i" title="Insert state">M-RET</kbd><sup>i</sup> are meant for **Insert** state.  The name in
parentheses is the command, which you can always run with
<kbd>SPC :</kbd> or <kbd>M-x</kbd>.

-   <kbd>SPC</kbd> is the *leader*: commands that work anywhere.
-   <kbd>SPC m</kbd> is the *local leader*: commands for the current major
    mode, here Org.
-   In Insert state, use <kbd class="i" title="Insert state">M-SPC</kbd><sup>i</sup> and <kbd class="i" title="Insert state">M-SPC m</kbd><sup>i</sup> instead.
-   <kbd>SPC u</kbd> is the prefix argument, <kbd>C-u</kbd> in stock Emacs.
    Press it twice for a double prefix.  Numbers are typed directly:
    <kbd>3 SPC m t</kbd>.  Zero needs the prefix, <kbd>SPC u 0 SPC X</kbd>,
    since <kbd>0</kbd> alone goes to the beginning of the line.

Some commands have no short key in Doom.  They keep their stock key, such
as <kbd>C-c C-x C-c</kbd>.  Most stock keys that start with <kbd>C-c</kbd>
still work in Doom, even where this manual shows a shorter one.  Use
<kbd>SPC h w</kbd> (`where-is`) to find the keys of a command, and
<kbd>SPC h k</kbd> (`helpful-key`) to find the command of a key.

Org mode often uses the same key for different functions, depending on
context.  The command that is bound to such keys has a generic name, like
`org-metaright`.  In the manual, we will, wherever possible, give the
function that is internally called by the generic command.  For example,
in the chapter on document structure, <kbd>M-l</kbd> will be listed to
call `org-do-demote`, while in the chapter on tables, it will be listed to
call `org-table-move-column-right`.

---

[← History](02-history.md) · [Contents](README.md) · [Document Structure →](04-document-structure.md)
