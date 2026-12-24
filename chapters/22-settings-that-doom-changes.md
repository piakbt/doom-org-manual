<a id="settings-that-doom-changes"></a>

# Settings that Doom changes

The text of this manual describes the defaults of stock Org.  In a Doom
Emacs with the default modules, these variables mentioned in the manual
have different values.  The table was made by comparing both programs.

<table>


<colgroup>
<col  class="org-left">

<col  class="org-left">

<col  class="org-left">

<col  class="org-left">
</colgroup>
<thead>
<tr>
<th scope="col" class="org-left">Variable</th>
<th scope="col" class="org-left">Stock Org</th>
<th scope="col" class="org-left">Doom</th>
<th scope="col" class="org-left">See</th>
</tr>
</thead>
<tbody>
<tr>
<td class="org-left"><code>org-directory</code></td>
<td class="org-left"><code>~/org</code></td>
<td class="org-left"><code>~/org/</code>. Set it outside <code>after!</code>.</td>
<td class="org-left"><a href="03-introduction.md#activation">Activation</a></td>
</tr>

<tr>
<td class="org-left"><code>org-default-notes-file</code></td>
<td class="org-left"><code>~/.notes</code></td>
<td class="org-left"><code>notes.org</code> in <code>org-directory</code></td>
<td class="org-left"><a href="12-capture-and-attachments.md#setting-up-capture">Setting up capture</a></td>
</tr>

<tr>
<td class="org-left"><code>org-startup-indented</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>t</code>. Clean view is on.</td>
<td class="org-left"><a href="19-miscellaneous.md#a-cleaner-outline-view">A Cleaner Outline View</a></td>
</tr>

<tr>
<td class="org-left"><code>org-hide-leading-stars</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><a href="19-miscellaneous.md#a-cleaner-outline-view">A Cleaner Outline View</a></td>
</tr>

<tr>
<td class="org-left"><code>org-cycle-emulate-tab</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><a href="04-document-structure.md#global-and-local-cycling">Global and local cycling</a></td>
</tr>

<tr>
<td class="org-left"><code>org-insert-heading-respect-content</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>t</code>. New headings go after the subtree.</td>
<td class="org-left"><a href="04-document-structure.md#structure-editing">Structure Editing</a></td>
</tr>

<tr>
<td class="org-left"><code>org-M-RET-may-split-line</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><a href="04-document-structure.md#structure-editing">Structure Editing</a></td>
</tr>

<tr>
<td class="org-left"><code>org-list-allow-alphabetical</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>t</code>. Lists like <code>a.</code> and <code>A)</code> work.</td>
<td class="org-left"><a href="04-document-structure.md#plain-lists">Plain Lists</a></td>
</tr>

<tr>
<td class="org-left"><code>org-link-frame-setup</code></td>
<td class="org-left">files open in another window</td>
<td class="org-left">files open in the same window</td>
<td class="org-left"><a href="06-hyperlinks.md#handling-links">Handling Links</a></td>
</tr>

<tr>
<td class="org-left"><code>org-link-abbrev-alist</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>github:</code>, <code>wikipedia:</code>, <code>gmap:</code>, <code>google:</code> and others</td>
<td class="org-left"><a href="06-hyperlinks.md#link-abbreviations">Link Abbreviations</a></td>
</tr>

<tr>
<td class="org-left"><code>org-todo-keywords</code></td>
<td class="org-left"><code>TODO</code>, <code>DONE</code></td>
<td class="org-left">three sets, see the link</td>
<td class="org-left"><a href="07-todo-items.md#extended-use-of-todo-keywords">Extended Use of TODO Keywords</a></td>
</tr>

<tr>
<td class="org-left"><code>org-todo-keyword-faces</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left">colors for Doom&rsquo;s keywords</td>
<td class="org-left"><a href="07-todo-items.md#faces-for-todo-keywords">Faces for TODO keywords</a></td>
</tr>

<tr>
<td class="org-left"><code>org-enforce-todo-dependencies</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>t</code>. Open children block DONE.</td>
<td class="org-left"><a href="07-todo-items.md#todo-dependencies">TODO dependencies</a></td>
</tr>

<tr>
<td class="org-left"><code>org-priority-faces</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left">colors for A, B and C</td>
<td class="org-left"><a href="07-todo-items.md#priorities">Priorities</a></td>
</tr>

<tr>
<td class="org-left"><code>org-modules</code></td>
<td class="org-left">eleven link modules</td>
<td class="org-left"><code>nil</code>. Doom loads link types when needed; habits must be added.</td>
<td class="org-left"><a href="07-todo-items.md#tracking-your-habits">Tracking your habits</a></td>
</tr>

<tr>
<td class="org-left"><code>org-tags-column</code></td>
<td class="org-left">-77</td>
<td class="org-left">0. Tags follow the headline directly.</td>
<td class="org-left"><a href="08-tags.md#setting-tags">Setting Tags</a></td>
</tr>

<tr>
<td class="org-left"><code>org-tags-exclude-from-inheritance</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>crypt</code></td>
<td class="org-left"><a href="08-tags.md#tag-inheritance">Tag Inheritance</a></td>
</tr>

<tr>
<td class="org-left"><code>org-refile-targets</code></td>
<td class="org-left"><code>nil</code> (level 1, this buffer)</td>
<td class="org-left">levels 1&ndash;3, this buffer and agenda files</td>
<td class="org-left"><a href="11-refiling-and-archiving.md#refile-and-copy">Refile and Copy</a></td>
</tr>

<tr>
<td class="org-left"><code>org-refile-use-outline-path</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>file</code></td>
<td class="org-left"><a href="11-refiling-and-archiving.md#refile-and-copy">Refile and Copy</a></td>
</tr>

<tr>
<td class="org-left"><code>org-outline-path-complete-in-steps</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><code>nil</code>. The whole path is completed at once.</td>
<td class="org-left"><a href="11-refiling-and-archiving.md#refile-and-copy">Refile and Copy</a></td>
</tr>

<tr>
<td class="org-left"><code>org-archive-subtree-save-file-p</code></td>
<td class="org-left"><code>from-org</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><a href="11-refiling-and-archiving.md#moving-a-tree-to-an-archive-file">Moving a tree to an archive file</a></td>
</tr>

<tr>
<td class="org-left"><code>org-capture-templates</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left">see the link</td>
<td class="org-left"><a href="12-capture-and-attachments.md#capture-templates">Capture templates</a></td>
</tr>

<tr>
<td class="org-left"><code>org-attach-id-dir</code></td>
<td class="org-left"><code>data/</code></td>
<td class="org-left"><code>.attach/</code> in <code>org-directory</code></td>
<td class="org-left"><a href="12-capture-and-attachments.md#attachment-defaults-and-dispatcher">Attachment defaults and dispatcher</a></td>
</tr>

<tr>
<td class="org-left"><code>org-attach-use-inheritance</code></td>
<td class="org-left"><code>selective</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><a href="12-capture-and-attachments.md#attachment-options">Attachment options</a></td>
</tr>

<tr>
<td class="org-left"><code>org-agenda-files</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>org-directory</code></td>
<td class="org-left"><a href="13-agenda-views.md#agenda-files">Agenda Files</a></td>
</tr>

<tr>
<td class="org-left"><code>org-agenda-span</code></td>
<td class="org-left"><code>week</code></td>
<td class="org-left">10</td>
<td class="org-left"><a href="13-agenda-views.md#weekly-daily-agenda">Weekly/daily agenda</a></td>
</tr>

<tr>
<td class="org-left"><code>org-agenda-start-day</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>-3d</code></td>
<td class="org-left"><a href="13-agenda-views.md#weekly-daily-agenda">Weekly/daily agenda</a></td>
</tr>

<tr>
<td class="org-left"><code>org-agenda-start-on-weekday</code></td>
<td class="org-left">1</td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><a href="13-agenda-views.md#weekly-daily-agenda">Weekly/daily agenda</a></td>
</tr>

<tr>
<td class="org-left"><code>org-agenda-window-setup</code></td>
<td class="org-left"><code>reorganize-frame</code></td>
<td class="org-left"><code>current-window</code></td>
<td class="org-left"><a href="13-agenda-views.md#agenda-views">Agenda Views</a></td>
</tr>

<tr>
<td class="org-left"><code>org-agenda-inhibit-startup</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>t</code>. <code>STARTUP</code> options are ignored when the agenda opens a file.</td>
<td class="org-left"><a href="20-hacking.md#speeding-up-your-agendas">Speeding Up Your Agendas</a></td>
</tr>

<tr>
<td class="org-left"><code>org-use-sub-superscripts</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><code>{}</code>. Only <code>a_{b}</code> is a subscript, <code>a_b</code> is not.</td>
<td class="org-left"><a href="14-markup-for-rich-contents.md#subscripts-and-superscripts">Subscripts and Superscripts</a></td>
</tr>

<tr>
<td class="org-left"><code>org-image-actual-width</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><a href="14-markup-for-rich-contents.md#images-and-link-previews">Images and link previews</a></td>
</tr>

<tr>
<td class="org-left"><code>org-export-backends</code></td>
<td class="org-left">without Markdown</td>
<td class="org-left">with Markdown</td>
<td class="org-left"><a href="15-exporting.md#the-export-dispatcher">The Export Dispatcher</a></td>
</tr>

<tr>
<td class="org-left"><code>org-export-with-smart-quotes</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><a href="15-exporting.md#export-settings">Export Settings</a></td>
</tr>

<tr>
<td class="org-left"><code>org-confirm-babel-evaluate</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><code>nil</code>. <b>Code runs without asking.</b></td>
<td class="org-left"><a href="18-working-with-source-code.md#evaluating-code-blocks">Evaluating Code Blocks</a></td>
</tr>

<tr>
<td class="org-left"><code>org-src-preserve-indentation</code></td>
<td class="org-left"><code>nil</code></td>
<td class="org-left"><code>t</code></td>
<td class="org-left"><a href="18-working-with-source-code.md#editing-source-code">Editing Source Code</a></td>
</tr>

<tr>
<td class="org-left"><code>org-src-window-setup</code></td>
<td class="org-left"><code>reorganize-frame</code></td>
<td class="org-left"><code>other-window</code></td>
<td class="org-left"><a href="18-working-with-source-code.md#editing-source-code">Editing Source Code</a></td>
</tr>
</tbody>
</table>

Hooks and settings that only matter inside Emacs are left out.  To see the
current value of any variable, use <kbd>SPC h v</kbd> (`helpful-variable`).

---

[← History and Acknowledgments](21-history-and-acknowledgments.md) · [Contents](README.md) · [Known problems →](23-known-problems.md)
