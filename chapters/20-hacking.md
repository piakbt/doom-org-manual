<a id="hacking"></a>

# Hacking

This appendix describes some ways a user can extend the functionality
of Org.


<a id="hooks"></a>

## Hooks

Org has numerous hook variables for adding functionality.  A
complete list of hooks with documentation is maintained by the Worg
project at <https://orgmode.org/worg/doc.html#hooks>.


<a id="add-on-packages"></a>

## Add-on Packages

Various authors wrote many add-on packages for Org.  Some
of these packages used to be part of the `org-mode` repository but are
now hosted in a separate `org-contrib` repository
[here](https://git.sr.ht/~bzg/org-contrib).  A Worg page with more
information is at: <https://orgmode.org/worg/org-contrib/>.


<a id="adding-hyperlink-types"></a>

## Adding Hyperlink Types

Org has many built-in hyperlink types (see [Hyperlinks](06-hyperlinks.md#hyperlinks)), and an
interface for adding new link types.  The following example shows the
process of adding Org links to Unix man pages, which look like this

    [[man:printf][The printf manual]]

The following `ol-man.el` file implements it

```emacs-lisp
;;; ol-man.el - Support for links to man pages in Org mode
(require 'ol)

(org-link-set-parameters "man"
                         :follow #'org-man-open
                         :export #'org-man-export
                         :store #'org-man-store-link)

(defcustom org-man-command 'man
  "The Emacs command to be used to display a man page."
  :group 'org-link
  :type '(choice (const man) (const woman)))

(defun org-man-open (path _)
  "Visit the manpage on PATH.
PATH should be a topic that can be thrown at the man command."
  (funcall org-man-command path))

(defun org-man-store-link (&optional _interactive?)
  "Store a link to a man page."
  (when (memq major-mode '(Man-mode woman-mode))
    ;; This is a man page, we do make this link.
    (let* ((page (org-man-get-page-name))
           (link (concat "man:" page))
           (description (format "Man page for %s" page)))
      (org-link-store-props
       :type "man"
       :link link
       :description description))))

(defun org-man-get-page-name ()
  "Extract the page name from the buffer name."
  ;; This works for both `Man-mode' and `woman-mode'.
  (if (string-match " \\(\\S-+\\)\\*" (buffer-name))
      (match-string 1 (buffer-name))
    (error "Cannot create link to this man page")))

(defun org-man-export (link description format _)
  "Export a man page link from Org files."
  (let ((path (format "http://man.he.net/?topic=%s&section=all" link))
        (desc (or description link)))
    (pcase format
      (`html (format "<a target=\"_blank\" href=\"%s\">%s</a>" path desc))
      (`latex (format "\\href{%s}{%s}" path desc))
      (`texinfo (format "@uref{%s,%s}" path desc))
      (`ascii (format "%s (%s)" desc path))
      (t path))))

(provide ol-man)
;;; ol-man.el ends here
```

To activate links to man pages in Org, enter this in the Emacs init
file:

```emacs-lisp
(require 'ol-man)
```

A review of `ol-man.el`:

1.  First, `(require 'ol)` ensures that `ol.el` is loaded.

2.  Then `org-link-set-parameters` defines a new link type with `man`
    prefix and associates functions for following, exporting and
    storing such links.  See the variable `org-link-parameters` for
    a complete list of possible associations.

3.  The rest of the file implements necessary variables and functions.
    
    For example, `org-man-store-link` is responsible for storing a link
    when `org-store-link` (see [Handling Links](06-hyperlinks.md#handling-links)) is called from a buffer
    displaying a man page.  It is passed an argument `interactive?`
    which this function does not use, but other store functions used to
    behave differently when a link is stored interactively by the user.
    It first checks if the major mode is appropriate.  If check fails,
    the function returns `nil`, which means it isn&rsquo;t responsible for
    creating a link to the current buffer.  Otherwise, the function
    makes a link string by combining the `man:` prefix with the man
    topic.  It also provides a default description.  The function
    `org-insert-link` can insert it back into an Org buffer later on.


<a id="adding-hyperlink-preview"></a>

## Adding Hyperlink preview

By default, Org supports previewing external links for links of type
`file` and `attachment` that point to image files. (See [Images](14-markup-for-rich-contents.md#images).)

Support for previewing other link types inline can be added to Org in
the following way:

1.  Add a `:preview` link parameter to the link type using
    `org-link-set-parameters`.  As an example, here we add previews for
    the `docview` link type.
    
    ```emacs-lisp
    (org-link-set-parameters
     "docview" :preview #'org-link-docview-preview)
    ```

2.  The value of the `:preview` parameter must be a function that
    accepts three arguments:
    
    -   an overlay placed from the start to the end of the link,
    -   the link path, as a string, and
    -   the syntax node for the link.
    
    It must return a non-nil value to indicate preview success.  A
    value of `nil` implies that the preview failed, and the overlay
    placed on the link will be removed.
    
    In our example, we use the `convert` program (part of the
    `imagemagick` suite of tools) to create the thumbnail that is
    displayed inline.
    
    ```emacs-lisp
    (defun org-link-docview-preview (ov path _elem)
      "Preview file at PATH in overlay OV.
    
    _ELEM is the syntax node of the link element."
      (when (executable-find "convert")
        (let* ((path (expand-file-name (substitute-in-file-name path)))
               (output-file (expand-file-name (concat "org-docview-preview-"
                                                      (substring (sha1 path) 0 10)
                                                      ".png")
                                              temporary-file-directory)))
          ;; Create or find preview for path
          (when (or (file-readable-p output-file)
                    (= 0 (call-process
                          "convert"
                          nil (get-buffer-create "*Org Docview Preview Output*") nil
                          "-thumbnail" "x320" "-colorspace" "rgb"
                          "-background" "white" "-alpha" "remove" "-strip"
                          (concat path "[0]") output-file)))
            ;; If preview image is available, display it via the overlay
            (overlay-put ov 'display (create-image output-file))))))
    ```

3.  Now previews of docview links for supported document types (PDF,
    djvu) are generated (along with image file previews) when calling
    `org-link-preview`.


<a id="adding-export-backends"></a>

## Adding Export Backends

Org&rsquo;s export engine makes it easy for writing new backends.  The
framework on which the engine was built makes it easy to derive new
backends from existing ones.

The two main entry points to the export engine are:
`org-export-define-backend` and `org-export-define-derived-backend`.
To grok these functions, see `ox-latex.el` for an example of defining
a new backend from scratch, and `ox-beamer.el` for an example of
deriving from an existing engine.

For creating a new backend from scratch, first set its name as
a symbol in an alist consisting of elements and export functions.  To
make the backend visible to the export dispatcher, set `:menu-entry`
keyword.  For export options specific to this backend, set the
`:options-alist`.

For creating a new backend from an existing one, set
`:translate-alist` to an alist of export functions.  This alist
replaces the parent backend functions.

For complete documentation, see [the Org Export Reference on Worg](https://orgmode.org/worg/dev/org-export-reference.html).


<a id="tables-in-arbitrary-syntax"></a>

## Tables in Arbitrary Syntax

Due to Org&rsquo;s success in handling tables with Orgtbl, a frequently
requested feature is the use of Org&rsquo;s table functions in other modes,
e.g., LaTeX.  This would be hard to do in a general way without
complicated customization nightmares.  Moreover, that would take Org
away from its simplicity roots that Orgtbl has proven.  There is,
however, an alternate approach to accomplishing the same.

This approach involves implementing a custom *translate* function that
operates on a native Org *source table* to produce a table in another
format.  This strategy would keep the excellently working Orgtbl
simple and isolate complications, if any, confined to the translate
function.  To add more alien table formats, we just add more translate
functions.  Also the burden of developing custom translate functions
for new table formats is in the hands of those who know those formats
best.


<a id="radio-tables"></a>

### Radio tables

Radio tables are target locations for translated tables that are not near
their source.  Org finds the target location and inserts the translated
table.

The key to finding the target location is the magic words `BEGIN/END
RECEIVE ORGTBL`.  They have to appear as comments in the current mode.
If the mode is C, then:

```
/* BEGIN RECEIVE ORGTBL table_name */
/* END RECEIVE ORGTBL table_name */
```

At the location of source, Org needs a special line to direct Orgtbl
to translate and to find the target for inserting the translated
table.  For example:

    #+ORGTBL: SEND table_name translation_function arguments ...

`table_name` is the table&rsquo;s reference name, which is also used in the
receiver lines, and the `translation_function` is the Lisp function
that translates.  This line, in addition, may also contain alternating
key and value arguments at the end.  The translation function gets
these values as a property list.  A few standard parameters are
already recognized and acted upon before the translation function is
called:

-   **`:skip N`:** Skip the first N lines of the table.  Hlines do count; include them
    if they are to be skipped.

-   **`:skipcols (n1 n2 ...)`:** List of columns to be skipped.  First Org automatically discards
    columns with calculation marks and then sends the table to the
    translator function, which then skips columns as specified in
    `skipcols`.

To keep the source table intact in the buffer without being disturbed
when the source file is compiled or otherwise being worked on, use one
of these strategies:

-   Place the table in a block comment.  For example, in C mode you
    could wrap the table between `/*` and `*/` lines.

-   Put the table after an &ldquo;end&rdquo; statement.  For example `\bye` in TeX
    and `\end{document}` in LaTeX.

-   Comment and uncomment each line of the table during edits.  The
    <kbd>M-x orgtbl-toggle-comment</kbd> command makes toggling easy.


<a id="a-latex-example-of-radio-tables"></a>

### A LaTeX example of radio tables

To wrap a source table in LaTeX, use the `comment` environment
provided by `comment.sty`<sup><a id="fnr.169" class="footref" href="25-footnotes.md#fn.169" role="doc-backlink">169</a></sup>.  To
activate it, put `\usepackage{comment}` in the document header.
Orgtbl mode inserts a radio table skeleton<sup><a id="fnr.170" class="footref" href="25-footnotes.md#fn.170" role="doc-backlink">170</a></sup> with the command
<kbd>M-x orgtbl-insert-radio-table</kbd>, which prompts for a table
name.  For example, if `salesfigures` is the name, the template
inserts:

```
% BEGIN RECEIVE ORGTBL salesfigures
% END RECEIVE ORGTBL salesfigures
\begin{comment}
#+ORGTBL: SEND salesfigures orgtbl-to-latex
| | |
\end{comment}
```

The line `#+ORGTBL: SEND` tells Orgtbl mode to use the function
`orgtbl-to-latex` to convert the table to LaTeX format, then insert
the table at the target (receive) location named `salesfigures`.  Now
the table is ready for data entry.  It can even use spreadsheet
features<sup><a id="fnr.171" class="footref" href="25-footnotes.md#fn.171" role="doc-backlink">171</a></sup>:

```
% BEGIN RECEIVE ORGTBL salesfigures
% END RECEIVE ORGTBL salesfigures
\begin{comment}
#+ORGTBL: SEND salesfigures orgtbl-to-latex
| Month | Days | Nr sold | per day |
|-------+------+---------+---------|
| Jan   |   23 |      55 |     2.4 |
| Feb   |   21 |      16 |     0.8 |
| March |   22 |     278 |    12.6 |
#+TBLFM: $4=$3/$2;%.1f
% $ (optional extra dollar to keep Font Lock happy, see footnote)
\end{comment}
```

After editing, <kbd>C-c C-c</kbd> inserts the translated table at the
target location, between the two marker lines.

For hand-made custom tables, note that the translator needs to skip
the first two lines of the source table.  Also, the command has to
*splice* out the target table without the header and footer.

```
\begin{tabular}{lrrr}
Month & \multicolumn{1}{c}{Days} & Nr.\ sold & per day\\
% BEGIN RECEIVE ORGTBL salesfigures
% END RECEIVE ORGTBL salesfigures
\end{tabular}
%
\begin{comment}
#+ORGTBL: SEND salesfigures orgtbl-to-latex :splice t :skip 2
| Month | Days | Nr sold | per day |
|-------+------+---------+---------|
| Jan   |   23 |      55 |     2.4 |
| Feb   |   21 |      16 |     0.8 |
| March |   22 |     278 |    12.6 |
#+TBLFM: $4=$3/$2;%.1f
\end{comment}
```

The LaTeX translator function `orgtbl-to-latex` is already part of
Orgtbl mode and uses a `tabular` environment to typeset the table and
marks horizontal lines with `\hline`.  For additional parameters to
control output, see [Translator functions](#translator-functions):

-   **`:splice BOOLEAN`:** When {{{var(BOOLEAN}}} is non-`nil`, return only table body lines;
    i.e., not wrapped in `tabular` environment.  Default is `nil`.

-   **`:fmt FMT`:** Format string to warp each field.  It should contain `%s` for the
    original field value.  For example, to wrap each field value in
    dollar symbol, you could use `:fmt "$%s$"`.  Format can also wrap
    a property list with column numbers and formats, for example `:fmt
      (2 "$%s$" 4 "%s\\%%")`.  In place of a string, a function of one
    argument can be used; the function must return a formatted string.

-   **`:efmt EFMT`:** Format numbers as exponentials.  The spec should have `%s` twice for
    inserting mantissa and exponent, for example `"%s\\times10^{%s}"`.  This
    may also be a property list with column numbers and formats, for
    example `:efmt (2 "$%s\\times10^{%s}$" 4 "$%s\\cdot10^{%s}$")`.  After
    EFMT has been applied to a value, FMT&mdash;see
    above&mdash;is also applied.  Functions with two arguments can be
    supplied instead of strings.  By default, no special formatting is
    applied.


<a id="translator-functions"></a>

### Translator functions

Orgtbl mode has built-in translator functions: `orgtbl-to-csv`
(comma-separated values), `orgtbl-to-tsv` (TAB-separated values),
`orgtbl-to-latex`, `orgtbl-to-html`, `orgtbl-to-texinfo`,
`orgtbl-to-unicode` and `orgtbl-to-orgtbl`.  They use the generic
translator, `orgtbl-to-generic`, which delegates translations to
various export backends.

Properties passed to the function through the `ORGTBL SEND` line take
precedence over properties defined inside the function.  For example,
this overrides the default LaTeX line endings, `\\`, with `\\[2mm]`:

    #+ORGTBL: SEND test orgtbl-to-latex :lend " \\\\[2mm]"

For a new language translator, define a converter function.  It can be
a generic function, such as shown in this example.  It marks
a beginning and ending of a table with `!BTBL!` and `!ETBL!`;
a beginning and ending of lines with `!BL!` and `!EL!`; and uses a TAB
for a field separator:

```emacs-lisp
(defun orgtbl-to-language (table params)
  "Convert the orgtbl-mode TABLE to language."
  (orgtbl-to-generic
   table
   (org-combine-plists
    '(:tstart "!BTBL!" :tend "!ETBL!" :lstart "!BL!" :lend "!EL!" :sep "\t")
    params)))
```

The documentation for the `orgtbl-to-generic` function shows
a complete list of parameters, each of which can be passed through to
`orgtbl-to-latex`, `orgtbl-to-texinfo`, and any other function using
that generic function.

For complicated translations the generic translator function could be
replaced by a custom translator function.  Such a custom function must
take two arguments and return a single string containing the formatted
table.  The first argument is the table whose lines are a list of
fields or the symbol `hline`.  The second argument is the property
list consisting of parameters specified in the `#+ORGTBL: SEND` line.
Please share your translator functions by posting them to the Org
users mailing list, at <mailto:emacs-orgmode@gnu.org>.


<a id="dynamic-blocks"></a>

## Dynamic Blocks

Org supports *dynamic blocks* in Org documents.  They are inserted
with begin and end markers like any other code block, but the contents
are updated automatically by a user function.

You can insert a dynamic block with `org-dynamic-block-insert-dblock`,
which is bound to <kbd>C-c C-x x</kbd> by default.  For example,
<kbd>C-c C-x x c l o c k t a b l e RET</kbd> inserts a table that
updates the work time (see [Clocking Work Time](10-dates-and-times.md#clocking-work-time)).

Dynamic blocks can have names and function parameters.  The syntax is
similar to source code block specifications:

```
#+BEGIN: myblock :parameter1 value1 :parameter2 value2 ...
  ...
#+END:
```

These commands update dynamic blocks:

-   **<kbd>C-c C-x C-u</kbd> (`org-dblock-update`):** Update dynamic block at point.

-   **<kbd>SPC u C-c C-x C-u</kbd>:** Update all dynamic blocks in the current file.

Before updating a dynamic block, Org removes content between the
`BEGIN` and `END` markers.  Org then reads the parameters on the
`BEGIN` line for passing to the writer function as a plist.  The
previous content of the dynamic block becomes erased from the buffer
and appended to the plist under `:content`.

The syntax for naming a writer function with a dynamic block labeled
`myblock` is: `org-dblock-write:myblock`.

The following is an example of a dynamic block and a block writer function
that updates the time when the function was last run:

```
#+BEGIN: block-update-time :format "on %m/%d/%Y at %H:%M"
  ...
#+END:
```

The dynamic block&rsquo;s writer function:

```emacs-lisp
(defun org-dblock-write:block-update-time (params)
  (let ((fmt (or (plist-get params :format) "%d. %m. %Y")))
    (insert "Last block update at: "
            (format-time-string fmt))))
```

To keep dynamic blocks up-to-date in an Org file, use the function,
`org-update-all-dblocks` in hook, such as `before-save-hook`.  The
`org-update-all-dblocks` function does not run if the file is not in
Org mode.

Dynamic blocks, like any other block, can be narrowed with
`org-narrow-to-block`.


<a id="special-agenda-views"></a>

## Special Agenda Views

Org provides a special hook to further limit items in agenda views:
`agenda`, `agenda*`<sup><a id="fnr.172" class="footref" href="25-footnotes.md#fn.172" role="doc-backlink">172</a></sup>, `todo`, `alltodo`, `tags`, `tags-todo`, `tags-tree`.
Specify a custom function that tests inclusion of every matched item
in the view.  This function can also skip as much as is needed.

For a global condition applicable to agenda views, use the
`org-agenda-skip-function-global` variable.  Org uses a global
condition with `org-agenda-skip-function` for custom searching.

This example defines a function for a custom view showing TODO items
with `waiting` status.  Manually this is a multistep search process,
but with a custom view, this can be automated as follows:

The custom function searches the subtree for the `waiting` tag and
returns `nil` on match.  Otherwise, it gives the location from where
the search continues.

```emacs-lisp
(defun my-skip-unless-waiting ()
  "Skip trees that are not waiting"
  (let ((subtree-end (save-excursion (org-end-of-subtree t))))
    (if (re-search-forward ":waiting:" subtree-end t)
        nil          ; tag found, do not skip
      subtree-end))) ; tag not found, continue after end of subtree
```

To use this custom function in a custom agenda command:

```emacs-lisp
(org-add-agenda-custom-command
 '("b" todo "PROJECT"
   ((org-agenda-skip-function 'my-skip-unless-waiting)
    (org-agenda-overriding-header "Projects waiting for something: "))))
```

Note that this also binds `org-agenda-overriding-header` to a more
meaningful string suitable for the agenda view.

Search for entries with a limit set on levels for the custom search.
This is a general approach to creating custom searches in Org.  To
include all levels, use `LEVEL>0`<sup><a id="fnr.173" class="footref" href="25-footnotes.md#fn.173" role="doc-backlink">173</a></sup>.  Then to selectively pick the
matched entries, use `org-agenda-skip-function`, which also accepts
Lisp forms, such as `org-agenda-skip-entry-if` and
`org-agenda-skip-subtree-if`.  For example:

-   **`(org-agenda-skip-entry-if 'scheduled)`:** Skip current entry if it has been scheduled.

-   **`(org-agenda-skip-entry-if 'notscheduled)`:** Skip current entry if it has not been scheduled.

-   **`(org-agenda-skip-entry-if 'deadline)`:** Skip current entry if it has a deadline.

-   **`(org-agenda-skip-entry-if 'scheduled 'deadline)`:** Skip current entry if it has a deadline, or if it is scheduled.

-   **`(org-agenda-skip-entry-if 'todo '("TODO" "WAITING"))`:** Skip current entry if the TODO keyword is TODO or WAITING.

-   **`(org-agenda-skip-entry-if 'todo 'done)`:** Skip current entry if the TODO keyword marks a DONE state.

-   **`(org-agenda-skip-entry-if 'timestamp)`:** Skip current entry if it has any timestamp, may also be deadline or
    scheduled.

-   **`(org-agenda-skip-entry-if 'regexp "regular expression")`:** Skip current entry if the regular expression matches in the entry.

-   **`(org-agenda-skip-entry-if 'notregexp "regular expression")`:** Skip current entry unless the regular expression matches.

-   **`(org-agenda-skip-subtree-if 'regexp "regular expression")`:** Same as above, but check and skip the entire subtree.

The following is an example of a search for `waiting` without the
special function:

```emacs-lisp
(org-add-agenda-custom-command
 '("b" todo "PROJECT"
   ((org-agenda-skip-function '(org-agenda-skip-subtree-if
                                'regexp ":waiting:"))
    (org-agenda-overriding-header "Projects waiting for something: "))))
```


<a id="speeding-up-your-agendas"></a>

## Speeding Up Your Agendas

Some agenda commands slow down when the Org files grow in size or
number.  Here are tips to speed up:

-   Reduce the number of Org agenda files to avoid slowdowns due to hard drive
    accesses.

-   Reduce the number of DONE and archived headlines so agenda
    operations that skip over these can finish faster.

-   Do not dim blocked tasks:
    
    ```emacs-lisp
    (setq org-agenda-dim-blocked-tasks nil)
    ```

-   Stop preparing agenda buffers on startup:
    
    ```emacs-lisp
    (setq org-agenda-inhibit-startup t)
    ```

-   Disable tag inheritance for agendas:
    
    ```emacs-lisp
    (setq org-agenda-use-tag-inheritance nil)
    ```

-   Disable parsing of some properties:
    
    ```emacs-lisp
    (setq org-agenda-ignore-properties '(stats))
    ```
    
    This will disable parsing and updating statistic cookies.

These options can be applied to selected agenda views.  For more
details about generation of agenda views, see the docstrings for the
relevant variables, and this [dedicated Worg page](https://orgmode.org/worg/agenda-optimization.html) for agenda
optimization.


<a id="extracting-agenda-information"></a>

## Extracting Agenda Information

Org provides commands to access agendas through Emacs batch mode.
Through this command-line interface, agendas are automated for further
processing or printing.

`org-batch-agenda` creates an agenda view in ASCII and outputs to
standard output.  This command takes one string parameter.  When
string consists of a single character, Org uses it as a key to
`org-agenda-custom-commands`.  These are the same ones available
through the agenda dispatcher (see [The Agenda Dispatcher](13-agenda-views.md#the-agenda-dispatcher)).

This example command line directly prints the TODO list to the printer:

    emacs -batch -l ~/.emacs -eval '(org-batch-agenda "t")' | lpr

When the string parameter length is two or more characters, Org
matches it with tags/TODO strings.  For example, this example command
line prints items tagged with `shop`, but excludes items tagged with
`NewYork`:

```
emacs -batch -l ~/.emacs                                      \
      -eval '(org-batch-agenda "+shop-NewYork")' | lpr
```

An example showing on-the-fly parameter modifications:

```
emacs -batch -l ~/.emacs                                      \
   -eval '(org-batch-agenda "a"                               \
           org-agenda-span (quote month)                      \
           org-agenda-include-diary nil                       \
           org-agenda-files (quote ("~/org/project.org")))'   \
   | lpr
```

which produces an agenda for the next 30 days from just the
`~/org/projects.org` file.

For structured processing of agenda output, use `org-batch-agenda-csv`
with the following fields:

-   **category:** The category of the item
-   **head:** The headline, without TODO keyword, TAGS and PRIORITY
-   **type:** The type of the agenda entry, can be
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><code>todo</code></td>
    <td class="org-left">selected in TODO match</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>tagsmatch</code></td>
    <td class="org-left">selected in tags match</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>diary</code></td>
    <td class="org-left">imported from diary</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>deadline</code></td>
    <td class="org-left">a deadline</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>scheduled</code></td>
    <td class="org-left">scheduled</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>timestamp</code></td>
    <td class="org-left">appointment, selected by timestamp</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>closed</code></td>
    <td class="org-left">entry was closed on date</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>upcoming-deadline</code></td>
    <td class="org-left">warning about nearing deadline</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>past-scheduled</code></td>
    <td class="org-left">forwarded scheduled item</td>
    </tr>
    
    <tr>
    <td class="org-left"><code>block</code></td>
    <td class="org-left">entry has date block including date</td>
    </tr>
    </tbody>
    </table>

-   **todo:** The TODO keyword, if any
-   **tags:** All tags including inherited ones, separated by colons
-   **date:** The relevant date, like `2007-2-14`
-   **time:** The time, like `15:00-16:50`
-   **extra:** String with extra planning info
-   **priority-l:** The priority letter if any was given
-   **priority-n:** The computed numerical priority

If the selection of the agenda item was based on a timestamp,
including those items with `DEADLINE` and `SCHEDULED` keywords, then
Org includes date and time in the output.

If the selection of the agenda item was based on a timestamp  (or
deadline/scheduled), then Org includes date and time in the output.

Here is an example of a post-processing script in Perl.  It takes the
CSV output from Emacs and prints with a checkbox:

```perl
#!/usr/bin/perl

# define the Emacs command to run
$cmd = "emacs -batch -l ~/.emacs -eval '(org-batch-agenda-csv \"t\")'";

# run it and capture the output
$agenda = qx{$cmd 2>/dev/null};

# loop over all lines
foreach $line (split(/\n/,$agenda)) {
    # get the individual values
    ($category,$head,$type,$todo,$tags,$date,$time,$extra,
     $priority_l,$priority_n) = split(/,/,$line);
    # process and print
    print "[ ] $head\n";
}
```


<a id="using-the-property-api"></a>

## Using the Property API

Here is a description of the functions that can be used to work with
properties.

<div class="defun" id="orgbb3b82c">
<p>
Get all properties of the entry at point-or-marker POM.
This includes the TODO keyword, the tags, time strings for deadline,
scheduled, and clocking, and any additional properties defined in the
entry.  The return value is an alist.  Keys may occur multiple times
if the property key was used several times.  POM may also
be <code>nil</code>, in which case the current entry is used.  If
WHICH is <code>nil</code> or <code>all</code>, get all properties.  If
WHICH is <code>special</code> or <code>standard</code>, only get that subclass.
</p>

</div>

<div class="defun" id="org55d901a">
<p>
Get value of PROPERTY for entry at point-or-marker
POM.  By default, this only looks at properties defined
locally in the entry.  If INHERIT is non-<code>nil</code> and the
entry does not have the property, then also check higher levels of the
hierarchy.  If INHERIT is the symbol <code>selective</code>, use
inheritance if and only if the setting of
<code>org-use-property-inheritance</code> selects PROPERTY for
inheritance.
</p>

</div>

<div class="defun" id="org46515d1">
<p>
Delete the property PROPERTY from entry at point-or-marker
POM.
</p>

</div>

<div class="defun" id="org85babcd">
<p>
Set PROPERTY to VALUES for entry at
point-or-marker POM.
</p>

</div>

<div class="defun" id="orgb4a2353">
<p>
Get all property keys in the current buffer.
</p>

</div>

<div class="defun" id="org281f39b">
<p>
Insert a property drawer for the current entry.
</p>

</div>

<div class="defun" id="orgbca31ea">
<p>
Set PROPERTY at point-or-marker POM to
VALUES.  VALUES should be a list of strings.
They are concatenated, with spaces as separators.
</p>

</div>

<div class="defun" id="org6de6a60">
<p>
Treat the value of the property PROPERTY as
a whitespace-separated list of values and return the values as a list
of strings.
</p>

</div>

<div class="defun" id="orgab96c36">
<p>
Treat the value of the property PROPERTY as
a whitespace-separated list of values and make sure that
VALUE is in this list.
</p>

</div>

<div class="defun" id="org9fb6762">
<p>
Treat the value of the property PROPERTY as
a whitespace-separated list of values and make sure that
VALUE is <i>not</i> in this list.
</p>

</div>

<div class="defun" id="org30602b2">
<p>
Treat the value of the property PROPERTY as
a whitespace-separated list of values and check if VALUE is
in this list.
</p>

</div>

<div class="defopt" id="orgf1b31f2">
<p>
Hook for functions supplying allowed values for a specific property.
The functions must take a single argument, the name of the property,
and return a flat list of allowed values.  If <code>:ETC</code> is one of the
values, use the values as completion help, but allow also other values
to be entered.  The functions must return <code>nil</code> if they are not
responsible for this property.
</p>

</div>


<a id="using-the-mapping-api"></a>

## Using the Mapping API

Org has sophisticated mapping capabilities to find all entries
satisfying certain criteria.  Internally, this functionality is used
to produce agenda views, but there is also an API that can be used to
execute arbitrary functions for each or selected entries.  The main
entry point for this API is:

<div class="defun" id="org268c3ec">
<p>
Call FUNC at each headline selected by MATCH in
SCOPE.
</p>

<p>
FUNC is a function or a Lisp form.  With point positioned
at the beginning of the headline, call the function without arguments.
Org returns a list of return values of calls to the function.
</p>

<p>
To avoid preserving point, Org wraps the call to FUNC in
<code>save-excursion</code> form.  After evaluation, Org moves point to the end
of the line that was just processed.  Search continues from that point
forward.  This may not always work as expected under some conditions,
such as if the current subtree was removed by a previous archiving
operation.  In such rare circumstances, Org skips the next entry
entirely when it should not.  To stop Org from such skips, make
FUNC set the variable <code>org-map-continue-from</code> to a specific
buffer position.
</p>

<p>
MATCH is a tags/property/TODO match.  Org iterates only
matched headlines.  Org iterates over all headlines when
MATCH is <code>nil</code> or <code>t</code>.
</p>

<p>
SCOPE determines the scope of this command.  It can be any
of:
</p>

<dl class="org-dl">
<dt><code>nil</code></dt><dd>The current buffer, respecting the restriction, if any.</dd>

<dt><code>tree</code></dt><dd>The subtree started with the entry at point.</dd>

<dt><code>region</code></dt><dd>The entries within the active region, if any.</dd>

<dt><code>file</code></dt><dd>The current buffer, without restriction.</dd>

<dt><code>file-with-archives</code></dt><dd>The current buffer, and any archives associated with it.</dd>

<dt><code>agenda</code></dt><dd>All agenda files.</dd>

<dt><code>agenda-with-archives</code></dt><dd>All agenda files with any archive files associated with them.</dd>

<dt>list of filenames</dt><dd>If this is a list, all files in the list are scanned.</dd>
</dl>

<p>
The remaining arguments are treated as settings for the scanner&rsquo;s
skipping facilities.  Valid arguments are:
</p>

<dl class="org-dl">
<dt><code>archive</code></dt><dd>Skip trees with the <code>ARCHIVE</code> tag.</dd>

<dt><code>comment</code></dt><dd>Skip trees with the COMMENT keyword.</dd>

<dt>function or Lisp form</dt><dd>Used as value for <code>org-agenda-skip-function</code>, so whenever the
function returns <code>t</code>, FUNC is called for that entry and
search continues from the point where the function leaves it.</dd>
</dl>

</div>

The mapping routine can call any arbitrary function, even functions
that change metadata or query the property API (see [Using the Property API](#using-the-property-api)).  Here are some handy functions:

<div class="defun" id="orgb0dd5ca">
<p>
Change the TODO state of the entry.  See the docstring of the
functions for the many possible values for the argument
ARG.
</p>

</div>

<div class="defun" id="orgc83b04f">
<p>
Change the priority of the entry.  See the docstring of this function
for the possible values for ACTION.
</p>

</div>

<div class="defun" id="orgdda9785">
<p>
Toggle the tag TAG in the current entry.  Setting
ONOFF to either <code>on</code> or <code>off</code> does not toggle tag, but
ensure that it is either on or off.
</p>

</div>

<div class="defun" id="orgd3636c8">
<p>
Promote the current entry.
</p>

</div>

<div class="defun" id="org3cc2700">
<p>
Demote the current entry.
</p>

</div>

This example turns all entries tagged with `TOMORROW` into TODO
entries with keyword `UPCOMING`.  Org ignores entries in comment trees
and archive trees.

```emacs-lisp
(org-map-entries '(org-todo "UPCOMING")
                 "+TOMORROW" 'file 'archive 'comment)
```

The following example counts the number of entries with TODO keyword
`WAITING`, in all agenda files.

```emacs-lisp
(length (org-map-entries t "/+WAITING" 'agenda))
```

---

[← Miscellaneous](19-miscellaneous.md) · [Contents](README.md) · [History and Acknowledgments →](21-history-and-acknowledgments.md)
