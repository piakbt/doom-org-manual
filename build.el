;;; build.el --- build docs/index.html and chapters/*.md -*- lexical-binding: t; -*-
;; Usage: emacs --batch -l build.el
(require 'org) (require 'ox-html) (require 'ox-md) (require 'cl-lib)
(setq org-confirm-babel-evaluate nil make-backup-files nil coding-system-for-write 'utf-8 coding-system-for-read 'utf-8
      org-html-htmlize-output-type nil org-html-validation-link nil org-html-with-latex nil org-html-prefer-user-labels t
      org-html-head-include-default-style nil org-html-head-include-scripts nil)
(defconst b-dir (file-name-directory (or load-file-name buffer-file-name)))
(defconst b-css (with-temp-buffer (insert-file-contents (expand-file-name "docs/style.css" b-dir)) (buffer-string)))
(defun b-src-block (block _contents _info)
  (format "```%s\n%s```\n" (or (org-element-property :language block) "")
          (org-remove-indentation (org-element-property :value block))))
(defun b-headline (h contents info)
  "Export heading H with an anchor, and mark the start of chapters."
  (let ((md (org-md-headline h contents info)) (id (org-element-property :CUSTOM_ID h)))
    (when md
      (setq md (replace-regexp-in-string (format "\\`\\(?:\n*<a id=\"%s\"></a>\n+\\)" (regexp-quote id)) "" md t t))
      (concat (when (= 1 (org-export-get-relative-level h info))
                (format "\n\x01%s\n" (org-element-property :raw-value h)))
              (format "\n<a id=\"%s\"></a>\n\n" id) (string-trim-left md)))))
;; The text of an example block may lack the final newline, which would glue the
;; closing fence to the last line and break the page on GitHub.
(defun b-example-block (block _contents _info)
  (format "```\n%s\n```\n" (string-trim-right (car (org-export-unravel-code block)) "\n+")))
(org-export-define-derived-backend 'guide-md 'md
  :translate-alist '((headline . b-headline)
                     (src-block . b-src-block)
                     (example-block . b-example-block)))
(defconst b-nav "<nav class=\"top\"><a href=\"https://piakbt.github.io/doom-emacs-guide/doom-emacs-tutorial.html\">Doom tutorial</a> <a href=\"https://piakbt.github.io/doom-emacs-guide/doom-emacs-reference.html\">Doom reference</a> <a href=\"https://piakbt.github.io/doom-org-guide/\">Org guide</a> <strong>Org manual</strong> <a href=\"https://piakbt.github.io/doom-org-roam-manual/\">Org-roam manual</a></nav>")
(defun b-export (backend file plist)
  (with-temp-buffer
    (insert-file-contents (expand-file-name "doom-org-manual.org" b-dir))
    ;; escape < and > inside key names
    (goto-char (point-min))
    (while (re-search-forward "{{{[iv]?kbd(\\(.*?\\))}}}" nil t)
      (let ((s (match-string 1)))
        (when (string-match-p "[<>]" s)
          (replace-match (string-replace ">" "&gt;" (string-replace "<" "&lt;" s)) t t nil 1))))
    (org-mode)
    ;; readable, stable anchors
    (let ((seen (list "table-of-contents" "content")))   ; ids that the page itself uses
      (org-map-entries
       (lambda ()
         (let* ((base (string-trim (replace-regexp-in-string "[^a-z0-9]+" "-" (downcase (org-get-heading t t t t))) "-" "-"))
                (id base) (n 1))
           (while (member id seen) (setq n (1+ n) id (format "%s-%d" base n)))
           (push id seen)
           (org-entry-put nil "CUSTOM_ID" id)))))
    (let ((out (org-export-as backend nil nil nil plist)))
      (when (eq backend 'html)          ; side contents and links to the other guides
        (setq out (string-replace "<body>" "<body class=\"ref\">" out)
              out (replace-regexp-in-string "<div id=\"content\"[^>]*>" (lambda (m) (concat m "\n" b-nav)) out t t)))
      (with-temp-file (expand-file-name file b-dir) 
        (insert (string-trim out) "\n")))))
(b-export 'html "docs/index.html" (list :html-head (concat "<style>\n" b-css "</style>") :html-postamble nil))
;; The manual is too long for one Markdown file on GitHub: one file per chapter.
(defun b-split (file)
  (let ((dir (expand-file-name "chapters/" b-dir)) chapters cur ids)
    (with-temp-buffer
      (insert-file-contents file)
      (goto-char (point-min))
      (setq chapters (list (setq cur (list "Contents"))))
      (while (not (eobp))
        (let ((l (buffer-substring (line-beginning-position) (line-end-position))))
          (cond ((string-prefix-p "\x01" l) (push (setq cur (list (substring l 1))) chapters))
                ((and (string-prefix-p "# Footnotes" l) (not (cdr (assoc "Footnotes" chapters))))
                 (push (setq cur (list "Footnotes" l)) chapters))
                (t (setcdr cur (cons l (cdr cur))))))
        (forward-line 1)))
    (setq chapters (nreverse chapters))
    (mapc #'delete-file (directory-files dir t "\\.md\\'"))
    (let* ((n -1)
           (named (mapcar (lambda (c)
                            (setq n (1+ n))
                            (let ((slug (string-trim (replace-regexp-in-string "[^a-z0-9]+" "-" (downcase (car c))) "-" "-"))
                                  (text (string-join (reverse (cdr c)) "\n")))
                              (list (if (= n 0) "README.md" (format "%02d-%s.md" n slug)) (car c) text)))
                          chapters)))
      (dolist (c named)
        (with-temp-buffer
          (insert (nth 2 c)) (goto-char (point-min))
          (while (re-search-forward "id=\"\\([^\"]+\\)\"" nil t) (push (cons (match-string 1) (car c)) ids))))
      (cl-loop for c in named for i from 0 do
        (with-temp-file (expand-file-name (car c) dir)
          (insert (string-trim (nth 2 c)) "\n") (goto-char (point-min))
          (while (re-search-forward "](#\\([^)]+\\))\\|href=\"#\\([^\"]+\\)\"" nil t)
            (let* ((id (or (match-string 1) (match-string 2))) (f (cdr (assoc id ids))) (md (match-string 1)))
              (when (and f (not (equal f (car c))))
                (replace-match (if md (format "](%s#%s)" f id) (format "href=\"%s#%s\"" f id)) t t))
              (unless f                 ; e.g. a link to a table: keep the text
                (let ((end (match-end 0)))
                  (when (save-excursion (goto-char end) (re-search-backward "\\[\\([^][]*\\)\\](#" nil t))
                    (goto-char (match-beginning 0))
                    (when (looking-at "\\[\\([^][]*\\)\\](#[^)]*)") (replace-match (match-string 1) t t)))))))
          (goto-char (point-max))
          (let ((prev (and (> i 0) (nth (1- i) named))) (next (nth (1+ i) named)))
            (insert "\n---\n\n" (string-join (delq nil (list (and prev (format "[← %s](%s)" (nth 1 prev) (car prev))) (and (> i 0) "[Contents](README.md)") (and next (format "[%s →](%s)" (nth 1 next) (car next))))) " · ") "\n")))))))
(let ((tmp (make-temp-file "manual" nil ".md")))
  (b-export 'guide-md tmp nil)
  (b-split tmp)
  (delete-file tmp))
