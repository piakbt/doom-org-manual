<a id="markup-for-rich-contents"></a>

# Markup for Rich Contents

Org is primarily about organizing and searching through your
plain-text notes.  However, it also provides a lightweight yet robust
markup language for rich text formatting and more.  For instance, you
may want to center or emphasize text.  Or you may need to insert
a formula or image in your writing.  Org offers syntax for all of this
and more.  Used in conjunction with the export framework (see
[Exporting](15-exporting.md#exporting)), you can author beautiful documents in Org&mdash;like the fine
manual you are currently reading.


<a id="paragraphs"></a>

## Paragraphs

Paragraphs are separated by at least one empty line.  If you need to
enforce a line break within a paragraph, use `\\` at the end of
a line.

To preserve the line breaks, indentation and blank lines in a region,
but otherwise use normal formatting, you can use this construct, which
can also be used to format poetry.

```
#+BEGIN_VERSE
 Great clouds overhead
 Tiny black birds rise and fall
 Snow covers Emacs

    ---AlexSchroeder
#+END_VERSE
```

When quoting a passage from another document, it is customary to
format this as a paragraph that is indented on both the left and the
right margin.  You can include quotations in Org documents like this:

```
#+BEGIN_QUOTE
Everything should be made as simple as possible,
but not any simpler ---Albert Einstein
#+END_QUOTE
```

If you would like to center some text, do it like this:

```
#+BEGIN_CENTER
Everything should be made as simple as possible, \\
but not any simpler
#+END_CENTER
```


<a id="emphasis-and-monospace"></a>

## Emphasis and Monospace

You can make words `*bold*`, `/italic/`, `_underlined_`, `=verbatim=`
and `~code~`, and, if you must, `+strike-through+`.  Text in the code
and verbatim string is not processed for Org specific syntax; it is
exported verbatim.  Org provides a single command as entry point for
inserting the marker character.

-   **<kbd>C-c C-x C-f</kbd> (`org-emphasize`):** Prompt for a marker character and insert or change an emphasis.  If
    there is an active region, change that region to a new emphasis.  If
    there is no region, just insert the marker characters and position
    the cursor between them.

To turn off fontification for marked up text, you can set
`org-fontify-emphasized-text` to `nil`.  To narrow down the list of
the fontified markup syntax, you can customize
`org-emphasis-alist`<sup><a id="fnr.106" class="footref" href="25-footnotes.md#fn.106" role="doc-backlink">106</a></sup>.

To hide the emphasis markup characters in your buffers, set
`org-hide-emphasis-markers` to `t`.

Sometimes, when marked text also contains the marker character itself,
the result may be unsettling.  For example,

```
/One may expect this whole sentence to be italicized, but the
following ~user/?variable~ contains =/= character, which effectively
stops emphasis there./
```

You can use zero width space to help Org sorting out the ambiguity.
See [Escape Character](19-miscellaneous.md#escape-character) for more details.


<a id="subscripts-and-superscripts"></a>

## Subscripts and Superscripts

`^` and `_` are used to indicate super- and subscripts.  To increase
the readability of ASCII text, it is not necessary, but OK, to
surround multi-character sub- and superscripts with curly braces.  For
example

```
The radius of the sun is R_sun = 6.96 x 10^8 m.  On the other hand,
the radius of Alpha Centauri is R_{Alpha Centauri} = 1.28 x R_{sun}.
```

If you write a text where the underscore is often used in a different
context, Org&rsquo;s convention to always interpret these as subscripts can
get in your way.  Configure the variable `org-use-sub-superscripts`
and/or `org-export-with-sub-superscripts` to change this convention.
For example, when setting these variables to `{}`, `a_b` is not
displayed/exported<sup><a id="fnr.107" class="footref" href="25-footnotes.md#fn.107" role="doc-backlink">107</a></sup> as a subscript, but `a_{b}` is.

You can set both `org-use-sub-superscripts`
`org-export-with-sub-superscripts` in a file using the export option
`^:` (see [Export Settings](15-exporting.md#export-settings)).  For example,
`#+OPTIONS: ^:{}` sets the two options to `{}` and limits super- and
subscripts to the curly bracket notation.

You can also toggle the visual display of super- and subscripts:

-   **<kbd>C-c C-x \</kbd> (`org-toggle-pretty-entities`):** This command formats sub- and superscripts in a WYSIWYM way.

Set both `org-pretty-entities` and
`org-pretty-entities-include-sub-superscripts` to `t` to start with
super- and subscripts *visually* interpreted as specified by the
option `org-use-sub-superscripts`.


<a id="special-symbols"></a>

## Special Symbols

You can use LaTeX-like syntax to insert special symbols&mdash;named
entities&mdash;like `\alpha` to indicate the Greek letter, or `\to` to indicate
an arrow.  Completion for these symbols is available, just type `\`
and maybe a few letters, and press <kbd class="i" title="Insert state">C-SPC</kbd><sup>i</sup> to see possible
completions.  If you need such a symbol inside a word, terminate it
with a pair of curly brackets.  For example

```
Pro tip: Given a circle \Gamma of diameter d, the length of its
circumference is \pi{}d.
```

A large number of entities is provided, with names taken from both
HTML and LaTeX; you can comfortably browse the complete list from
a dedicated buffer using the command `org-entities-help`.  It is also
possible to provide your own special symbols in the variable
`org-entities-user`.

During export, these symbols are transformed into the native format of
the exporter backend.  Strings like `\alpha` are exported as `&alpha;` in
the HTML output, and as `\(\alpha\)` in the LaTeX output.  Similarly, `\nbsp`
becomes `&nbsp;` in HTML and `~` in LaTeX.

If you would like to see entities displayed as UTF-8 characters, use
the following command<sup><a id="fnr.108" class="footref" href="25-footnotes.md#fn.108" role="doc-backlink">108</a></sup>:

-   **<kbd>C-c C-x \</kbd> (`org-toggle-pretty-entities`):** Toggle display of entities as UTF-8 characters.  This does not
    change the buffer content which remains plain ASCII, but it overlays
    the UTF-8 character for display purposes only.

In addition to regular entities defined above, Org exports in a
special way<sup><a id="fnr.109" class="footref" href="25-footnotes.md#fn.109" role="doc-backlink">109</a></sup> the following commonly used character
combinations: `\-` is treated as a shy hyphen, `--` and `---` are
converted into dashes, and `...` becomes a compact set of dots.


<a id="embedded-latex"></a>

## Embedded LaTeX

Plain ASCII is normally sufficient for almost all note-taking.
Exceptions include scientific notes, which often require mathematical
symbols and the occasional formula.  LaTeX<sup><a id="fnr.110" class="footref" href="25-footnotes.md#fn.110" role="doc-backlink">110</a></sup> is widely used to
typeset scientific documents.  Org mode supports embedding LaTeX code
into its files, because many academics are used to writing and reading
LaTeX source code, and because it can be readily processed to produce
pretty output for a number of export backends.


<a id="latex-fragments"></a>

### LaTeX fragments

Org mode can contain LaTeX math fragments, and it supports ways to
process these for several export backends.  When exporting to LaTeX,
the code is left as it is.  When exporting to HTML, Org can use either
[MathJax](https://www.mathjax.org) (see [Math formatting in HTML export](15-exporting.md#math-formatting-in-html-export)) or transcode the math
into images (see [Previewing LaTeX fragments](#previewing-latex-fragments)).

LaTeX fragments do not need any special marking at all.  The following
snippets are identified as LaTeX source code:

-   Environments of any kind<sup><a id="fnr.111" class="footref" href="25-footnotes.md#fn.111" role="doc-backlink">111</a></sup>.  The only requirement is that the
    `\begin` statement appears on a new line, preceded by only
    whitespace.

-   Text within the usual LaTeX math delimiters.  Prefer `\(...\)` for
    inline fragments.  The `$...$` alternative has some restrictions and
    may be a source of confusion.  To avoid conflicts with currency
    specifications, single `$` characters are only recognized as math
    delimiters if the enclosed text contains at most two line breaks, is
    directly attached to the `$` characters with no whitespace in
    between, and if the closing `$` is followed by whitespace or
    punctuation (but not a dash).
    
    Sometimes, it may be necessary to have a literal dollar symbol even
    when it is recognized as LaTeX math delimiter.  Org provides `\dollar` and
    `\USD` entities (see [Special Symbols](#special-symbols)) that are rendered as `$` for
    such scenarios.  Also, see [Escape Character](19-miscellaneous.md#escape-character).

For example:

```
\begin{equation}                        % arbitrary environments,
x=\sqrt{b}                              % even tables, figures, etc
\end{equation}

If $a^2=b$ and \( b=2 \), then the solution must be
either $$ a=+\sqrt{2} $$ or \[ a=-\sqrt{2} \].
```

LaTeX processing can be configured with the variable
`org-export-with-latex`.  The default setting is `t` which means
MathJax for HTML, and no processing for ASCII and LaTeX backends.
You can also set this variable on a per-file basis using one of these
lines:

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">
</colgroup>
<tbody>
<tr>
<td class="org-left"><code>#+OPTIONS: tex:t</code></td>
<td class="org-left">Do the right thing automatically (MathJax)</td>
</tr>

<tr>
<td class="org-left"><code>#+OPTIONS: tex:nil</code></td>
<td class="org-left">Do not process LaTeX fragments at all</td>
</tr>

<tr>
<td class="org-left"><code>#+OPTIONS: tex:verbatim</code></td>
<td class="org-left">Verbatim export, for jsMath or so</td>
</tr>
</tbody>
</table>


<a id="previewing-latex-fragments"></a>

### Previewing LaTeX fragments

If you have a working LaTeX installation and `dvipng`, `dvisvgm` or
`convert` installed<sup><a id="fnr.112" class="footref" href="25-footnotes.md#fn.112" role="doc-backlink">112</a></sup>, LaTeX fragments can be processed to
produce images of the typeset expressions to be used for inclusion
while exporting to HTML (see [LaTeX fragments](#latex-fragments)), or for inline
previewing within Org mode.

You can customize the variables `org-format-latex-options` and
`org-format-latex-header` to influence some aspects of the preview.
In particular, the `:scale` (and for HTML export, `:html-scale`)
property of the former can be used to adjust the size of the preview
images.

-   **<kbd>C-c C-x C-l</kbd> (`org-latex-preview`):** Produce a preview image of the LaTeX fragment at point and overlay
    it over the source code.  If there is no fragment at point, process
    all fragments in the current entry&mdash;between two headlines.
    
    When called with a single prefix argument, clear all images in the
    current entry.  Two prefix arguments produce a preview image for all
    fragments in the buffer, while three of them clear all the images in
    that buffer.

You can turn on the previewing of all LaTeX fragments in a file with

    #+STARTUP: latexpreview

To disable it, simply use

    #+STARTUP: nolatexpreview


<a id="using-cdlatex-to-enter-math"></a>

### Using CDLaTeX to enter math

CDLaTeX mode is a minor mode that is normally used in combination with
a major LaTeX mode like AUCTeX in order to speed-up insertion of
environments and math templates.  Inside Org mode, you can make use of
some of the features of CDLaTeX mode.  You need to install
`cdlatex.el` and `texmathp.el` (the latter comes also with AUCTeX).
The `cdlatex` package can be installed from
[NonGNU ELPA](https://elpa.nongnu.org/nongnu/cdlatex.html) with the
[Emacs
packaging system](https://www.gnu.org/software/emacs/manual/html_node/emacs/Package-Installation.html).  Do not use CDLaTeX mode itself under Org mode,
but use the special version Org CDLaTeX minor mode that comes as part
of Org.  Turn it on for the current buffer with <kbd>M-x org-cdlatex-mode</kbd>, or for all Org files with

```emacs-lisp
(add-hook 'org-mode-hook #'turn-on-org-cdlatex)
```

When this mode is enabled, the following features are present (for
more details see the documentation of CDLaTeX mode):

-   **<kbd>C-c {</kbd>:** Insert an environment template.

-   **<kbd>TAB</kbd>:** The <kbd>TAB</kbd> key expands the template if point is inside a
    LaTeX fragment<sup><a id="fnr.113" class="footref" href="25-footnotes.md#fn.113" role="doc-backlink">113</a></sup>.  For example, <kbd>TAB</kbd>
    expands `fr` to `\frac{}{}` and position point correctly inside the
    first brace.  Another <kbd>TAB</kbd> gets you into the second brace.
    
    Even outside fragments, <kbd>TAB</kbd> expands environment
    abbreviations at the beginning of a line.  For example, if you write
    `equ` at the beginning of a line and press <kbd>TAB</kbd>, this
    abbreviation is expanded to an `equation` environment.  To get
    a list of all abbreviations, type <kbd>M-x cdlatex-command-help</kbd>.

-   **<kbd>^</kbd>, <kbd>_</kbd>:** Pressing <kbd>_</kbd> and <kbd>^</kbd> inside a LaTeX fragment
    inserts these characters together with a pair of braces.  If you use
    <kbd>TAB</kbd> to move out of the braces, and if the braces surround
    only a single character or macro, they are removed again (depending
    on the variable `cdlatex-simplify-sub-super-scripts`).

-   **<kbd>`</kbd>:** Pressing the backquote followed by a character inserts math macros,
    also outside LaTeX fragments.  If you wait more than 1.5 seconds
    after the backquote, a help window pops up.

-   **<kbd>'</kbd>:** Pressing the single-quote followed by another character modifies the
    LaTeX symbol before point with an accent or a font.  If you wait
    more than 1.5 seconds after the single-quote, a help window pops up.
    Character modification works only inside LaTeX fragments; outside
    the quote is normal.


<a id="literal-examples"></a>

## Literal Examples

> **Doom:** In the editing buffer, <kbd>Z Z</kbd> returns and keeps your
> changes, <kbd>Z Q</kbd> discards them.

You can include literal examples that should not be subjected to
markup.  Such examples are typeset in monospace, so this is well
suited for source code and similar examples.

```
#+BEGIN_EXAMPLE
  Some example from a text file.
#+END_EXAMPLE
```

There is one limitation, however.  You must insert a comma right
before lines starting with either `*`, `,*`, `#+` or `,#+`, as those
may be interpreted as outlines nodes or some other special syntax.
Org transparently strips these additional commas whenever it accesses
the contents of the block.

```
#+BEGIN_EXAMPLE
,* I am no real headline
#+END_EXAMPLE
```

For simplicity when using small examples, you can also start the
example lines with a colon followed by a space.  There may also be
additional whitespace before the colon:

```
Here is an example
   : Some example from a text file.
```

If the example is source code from a programming language, or any
other text that can be marked up by Font Lock in Emacs, you can ask
for the example to look like the fontified Emacs buffer<sup><a id="fnr.114" class="footref" href="25-footnotes.md#fn.114" role="doc-backlink">114</a></sup>.  This
is done with the code block, where you also need to specify the name
of the major mode that should be used to fontify the example<sup><a id="fnr.115" class="footref" href="25-footnotes.md#fn.115" role="doc-backlink">115</a></sup>,
see [Structure Templates](19-miscellaneous.md#structure-templates) for shortcuts to easily insert code blocks.

```
#+BEGIN_SRC emacs-lisp
  (defun org-xor (a b)
    "Exclusive or."
    (if a (not b) b))
#+END_SRC
```

Both in `example` and in `src` snippets, you can add a `-n` switch to
the `#+BEGIN` line<sup><a id="fnr.116" class="footref" href="25-footnotes.md#fn.116" role="doc-backlink">116</a></sup>, to get the lines of the example numbered.
The `-n` takes an optional numeric argument specifying the starting
line number of the block.  If you use a `+n` switch, the numbering
from the previous numbered snippet is continued in the current one.
The `+n` switch can also take a numeric argument.  This adds the value
of the argument to the last line of the previous block to determine
the starting line number.

```
#+BEGIN_SRC emacs-lisp -n 20
  ;; This exports with line number 20.
  (message "This is line 21")
#+END_SRC

#+BEGIN_SRC emacs-lisp +n 10
  ;; This is listed as line 31.
  (message "This is line 32")
#+END_SRC
```

In literal examples, Org interprets strings like `(ref:name)` as
labels, and use them as targets for special hyperlinks like
`[[(name)]]`&mdash;i.e., the reference name enclosed in single
parentheses.  In HTML, hovering the mouse over such a link
remote-highlights the corresponding code line<sup><a id="fnr.117" class="footref" href="25-footnotes.md#fn.117" role="doc-backlink">117</a></sup>, which is kind of cool.

You can also add a `-r` switch which *removes* the labels from the
source code<sup><a id="fnr.118" class="footref" href="25-footnotes.md#fn.118" role="doc-backlink">118</a></sup>.  With the `-n`
switch, links to these references are labeled by the line numbers from
the code listing.  Otherwise, links use the labels with no parentheses.
Here is an example:

```
#+BEGIN_SRC emacs-lisp -n -r
  (save-excursion                 (ref:sc)
     (goto-char (point-min))      (ref:jump)
#+END_SRC
In line [[(sc)]] we remember the current position. [[(jump)][Line (jump)]]
jumps to point-min.
```

Source code and examples may be *indented* in order to align nicely
with the surrounding text, and in particular with plain list structure
(see [Plain Lists](04-document-structure.md#plain-lists)).  By default, Org only retains the relative
indentation between lines, e.g., when exporting the contents of the
block.  However, you can use the `-i` switch to also preserve the
global indentation, if it does matter.  See [Editing Source Code](18-working-with-source-code.md#editing-source-code).

If the syntax for the label format conflicts with the language syntax,
use a `-l` switch to change the format, for example

    #+BEGIN_SRC pascal -n -r -l "((%s))"

See also the variable `org-coderef-label-format`.

HTML export also allows examples to be published as text areas (see
[Text areas in HTML export](15-exporting.md#text-areas-in-html-export)).

Because the `#+BEGIN` &hellip; `#+END` patterns need to be added so often,
a shortcut is provided (see [Structure Templates](19-miscellaneous.md#structure-templates)).

-   **<kbd>SPC m '</kbd> (`org-edit-special`):** Edit the source code example at point in its native mode.  This
    works by switching to a temporary buffer with the source code.  You
    need to exit by pressing <kbd>SPC m '</kbd> again.  The edited version
    then replaces the old version in the Org buffer.  Fixed-width
    regions&mdash;where each line starts with a colon followed by a
    space&mdash;are edited using Artist mode<sup><a id="fnr.119" class="footref" href="25-footnotes.md#fn.119" role="doc-backlink">119</a></sup> to allow
    creating ASCII drawings easily.  Using this command in an empty line
    creates a new fixed-width region.

Calling `org-store-link` (see [Handling Links](06-hyperlinks.md#handling-links)) while editing a source
code example in a temporary buffer created with <kbd>SPC m '</kbd>
prompts for a label.  Make sure that it is unique in the current
buffer, and insert it with the proper formatting like `(ref:label)` at
the end of the current line.  Then the label is stored as a link
`(label)`, for retrieval with <kbd>SPC m l l</kbd>.


<a id="images-and-link-previews"></a>

## Images and link previews

> **Doom:** <kbd>z i</kbd> (`org-toggle-inline-images`) shows or hides the
> images in the buffer, and <kbd>RET</kbd> toggles a single one.  Images are
> shown in their own size unless you set a width with `#+ATTR_ORG: :width`,
> since `org-image-actual-width` is `nil`.

Org mode can display previews of hyperlinks (see [Hyperlinks](06-hyperlinks.md#hyperlinks))
inside Org buffers.  By default, only image links<sup><a id="fnr.120" class="footref" href="25-footnotes.md#fn.120" role="doc-backlink">120</a></sup> can
be previewed inline, where the images are displayed in place of the
link path.

You can customize the previews as described in [Adding Hyperlink preview](20-hacking.md#adding-hyperlink-preview).  Link previews do not have to display images &ndash; any kind of
display decoration (see [Overlay Properties](https://www.gnu.org/software/emacs/manual/html_node/elisp/Overlay-Properties.html)) can be
used.

You can preview the supported link types in the whole buffer, in the
current section, active region or at point with the following commands:

-   **<kbd>C-c C-x C-v</kbd> (`org-link-preview`):** Create inline previews for external links in the active region, if
    any; the link at point, if there is such; or in the current section
    otherwise.  With a prefix argument, clear link previews at point or
    in the current entry.  With a double prefix argument, preview all
    links in the buffer.  With triple prefix argument, hide previews for
    all links in the buffer.
    
    By default, only links without descriptions are previewed.  You
    can force displaying previews for all supported links (including
    links with descriptions) using a numeric argument of `1`.  This
    will toggle all previews in the active region, the link at point
    or the current section.  A numeric prefix argument of `11` will
    toggle previews in the whole buffer instead.
    
    Org mode can display link previews automatically when opening
    buffers.  Either customize `org-startup-with-link-previews` or use
    the `#+STARTUP: linkpreviews` keyword to enable previews for that
    specific buffer when opening it.  `#+STARTUP: nolinkpreviews` will
    disable previews on startup in the buffer.

-   **<kbd>C-c C-x C-M-v</kbd> (`org-link-preview-refresh`):** Assure inline display of external link previews in the whole buffer
    and refresh them.

-   **<kbd>M-x org-link-preview-region</kbd>:** Create inline previews for external links in the active region, or
    the buffer.  With a prefix argument, also preview links with a text
    description part.

-   **<kbd>M-x org-link-preview-clear</kbd>:** Clear external link previews in the active region, or the buffer.

Link previews can also be displayed when cycling the folding state.
When the custom option `org-cycle-link-previews-display` is set,
supported link types under the subtree (including images) will be
displayed automatically.


<a id="images"></a>

### Images

An image is a link to an image file<sup><a id="fnr.121" class="footref" href="25-footnotes.md#fn.121" role="doc-backlink">121</a></sup> that does not have a description part, for
example

    ./img/cat.jpg

If you wish to define a caption for the image (see [Captions](#captions)) and
maybe a label for internal cross-references (see [Internal Links](06-hyperlinks.md#internal-links)),
make sure that the link is on a line by itself and precede it with
`CAPTION` and `NAME` keywords as follows:

```
#+CAPTION: This is the caption for the next figure link (or table)
#+NAME:   fig:SED-HR4049
[[./img/a.jpg]]
```

When link previews are displayed as images, the image size and
alignment can be further customized.

By default, Org mode displays inline images according to their
actual width, but no wider than `fill-column` characters.

You can customize the displayed image width using
`org-image-actual-width` variable (globally) or
`ORG-IMAGE-ACTUAL-WIDTH` property (subtree-level)<sup><a id="fnr.122" class="footref" href="25-footnotes.md#fn.122" role="doc-backlink">122</a></sup>.
Their value can be the following:

-   (default) Non-`nil`, use the actual width of images when inlining
    them.  If the actual width is too wide, limit it according to
    `org-image-max-width`.
-   When set to a number, use ImageMagick (when available) to set the
    image&rsquo;s width to this value.
-   When set to a number in a list, try to get the width from any
    `#+ATTR.*` keyword if it matches a width specification like:
    
    ```
    #+ATTR_HTML: :width 300px
    ```
    
    and fall back on that number if none is found.
-   When set to `nil`, try to get the width from an `#+ATTR.*` keyword
    and fall back on the original width or `org-image-max-width` if
    none is found.

`org-image-max-width` limits the maximum displayed image width, but
only when the image width is not set explicitly.  Possible maximum
width can be set to:

-   (default) `fill-column`, limit width to `fill-column` number of
    characters.
-   `window`, limit width to current window width.
-   integer number, limit width to that specified number of pixels.
-   `nil`, do not limit the width.

Org mode can left-align, center or right-align the display of inline
images.  This setting is controlled (globally) by `org-image-align`.
Only standalone images are affected, corresponding to links with no
surrounding text in their paragraph except for whitespace.  Its
value can be the following:

-   (default) The symbol `left`, which inserts the image where the
    link appears in the buffer.
-   The symbol `center`, which will preview links centered in the
    Emacs window.
-   The symbol `right`, which will preview links right-aligned in the
    Emacs window.

Inline image alignment can be specified for each link using the
`#+ATTR.*` keyword if it matches an alignment specification like:

```
#+ATTR_HTML: :align center
```

Org will use the alignment specification from any `#+ATTR.*`
keyword, such as `#+ATTR_HTML` or `#+ATTR_LATEX`, but `#+ATTR_ORG`
(if present) will override the others.  For instance, this link

```
#+ATTR_HTML: :align right
#+ATTR_ORG: :align center
[[/path/to/image/file.png]]
```

will be displayed centered in Emacs but exported right-aligned to
HTML.

When `#+ATTR_ORG` is not set, inline image alignment is also read from
the `:center` attribute supported by some export backends (like HTML,
LaTeX and Beamer.)


<a id="captions"></a>

## Captions

You can assign a caption to a specific part of a document by inserting
a `CAPTION` keyword immediately before it:

```
#+CAPTION: This is the caption for the next table (or link)
| ... | ... |
|-----+-----|
```

Optionally, the caption can take the form:

    #+CAPTION[Short caption]: Longer caption.

Even though images and tables are prominent examples of captioned
structures, the same caption mechanism can apply to many
others&mdash;e.g., LaTeX equations, source code blocks.  Depending on the
export backend, those may or may not be handled.


<a id="horizontal-rules"></a>

## Horizontal Rules

A line consisting of only dashes, and at least 5 of them, is exported
as a horizontal line.


<a id="creating-footnotes"></a>

## Creating Footnotes

> **Doom:** <kbd>RET</kbd> also jumps between reference and definition.

A footnote is started by a footnote marker in square brackets in
column 0, no indentation allowed.  It ends at the next footnote
definition, headline, or after two consecutive empty lines.  The
footnote reference is simply the marker in square brackets, inside
text.  Markers always start with `fn:`.  For example:

```
The Org website[fn:1] now looks a lot better than it used to.
...
[fn:50] The link is: https://orgmode.org
```

Org mode extends the number-based syntax to *named* footnotes and
optional inline definition.  Here are the valid references:

-   **`[fn:NAME]`:** A named footnote reference, where NAME is a unique
    label word, or, for simplicity of automatic creation, a number.

-   **`[fn:: This is the inline definition of this footnote]`:** An anonymous footnote where the definition is given directly at the
    reference point.

-   **`[fn:NAME: a definition]`:** An inline definition of a footnote, which also specifies a name for
    the note.  Since Org allows multiple references to the same note,
    you can then use `[fn:NAME]` to create additional references.

Footnote labels can be created automatically, or you can create names
yourself.  This is handled by the variable `org-footnote-auto-label`
and its corresponding `STARTUP` keywords.  See the docstring of that
variable for details.

The following command handles footnotes:

-   **<kbd>SPC m f</kbd>:** The footnote action command.
    
    When point is on a footnote reference, jump to the definition.  When
    it is at a definition, jump to the&mdash;first&mdash;reference.
    
    Otherwise, create a new footnote.  Depending on the variable
    `org-footnote-define-inline`<sup><a id="fnr.123" class="footref" href="25-footnotes.md#fn.123" role="doc-backlink">123</a></sup>, the
    definition is placed right into the text as part of the reference,
    or separately into the location determined by the variable
    `org-footnote-section`.
    
    When this command is called with a prefix argument, a menu of
    additional options is offered:
    
    <table>
    
    
    <colgroup>
    <col  class="org-left">
    
    <col  class="org-left">
    </colgroup>
    <tbody>
    <tr>
    <td class="org-left"><kbd>s</kbd></td>
    <td class="org-left">Sort the footnote definitions by reference sequence.</td>
    </tr>
    
    <tr>
    <td class="org-left"><kbd>r</kbd></td>
    <td class="org-left">Renumber the simple <code>fn:N</code> footnotes.</td>
    </tr>
    
    <tr>
    <td class="org-left"><kbd>S</kbd></td>
    <td class="org-left">Short for first <kbd>r</kbd>, then <kbd>s</kbd> action.</td>
    </tr>
    
    <tr>
    <td class="org-left"><kbd>n</kbd></td>
    <td class="org-left">Rename all footnotes into a <code>fn:1</code> &hellip; <code>fn:n</code> sequence.</td>
    </tr>
    
    <tr>
    <td class="org-left"><kbd>d</kbd></td>
    <td class="org-left">Delete the footnote at point, including definition and references.</td>
    </tr>
    </tbody>
    </table>
    
    Depending on the variable `org-footnote-auto-adjust`<sup><a id="fnr.124" class="footref" href="25-footnotes.md#fn.124" role="doc-backlink">124</a></sup>, renumbering and sorting footnotes can be
    automatic after each insertion or deletion.

-   **<kbd>C-c C-c</kbd>:** If point is on a footnote reference, jump to the definition.  If it
    is at the definition, jump back to the reference.  When called at
    a footnote location with a prefix argument, offer the same menu as
    <kbd>SPC m f</kbd>.

-   **<kbd>C-c C-o</kbd> or <kbd>mouse-1/2</kbd>:** Footnote labels are also links to the corresponding definition or
    reference, and you can use the usual commands to follow these links.

---

[← Agenda Views](13-agenda-views.md) · [Contents](README.md) · [Exporting →](15-exporting.md)
