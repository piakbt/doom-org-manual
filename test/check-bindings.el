;;; check-bindings.el --- compare the guide with a running Doom Emacs -*- lexical-binding: t; -*-
;; Reads every "{{{kbd(KEY)}}} (~command~)" pair from doom-org-manual.org and
;; checks that KEY runs that command in the right buffer and Evil state.
;; Usage: test/run.sh   (writes test/report.txt, exits non-zero on mismatch)

(defvar gc-root (file-name-directory (directory-file-name (file-name-directory (or load-file-name buffer-file-name)))))
(defvar gc-dir (file-name-as-directory (make-temp-file "org-guide-" t)))
(setq org-directory gc-dir org-agenda-files (list gc-dir)
      org-roam-directory (expand-file-name "roam/" gc-dir)
      coding-system-for-write 'utf-8)
(make-directory (expand-file-name "roam/daily" gc-dir) t)

;; Generic commands that call another command, depending on what is at point.
(defconst gc-delegates
  (let (al)
    (dolist (d (with-temp-buffer (insert-file-contents (expand-file-name "test/delegates.el" gc-root)) (read (current-buffer))) al)
      (push (cadr d) (alist-get (car d) al)))))
;; Prefix commands that read one more key themselves.
(defconst gc-dispatchers
  '(org-sparse-tree org-agenda org-export-dispatch org-agenda-view-mode-dispatch org-attach org-ctrl-c-ctrl-c))

(defun gc-norm (cmd)
  (while (and (symbolp cmd) (fboundp cmd) (symbolp (symbol-function cmd)) (symbol-function cmd))
    (setq cmd (symbol-function cmd)))
  cmd)

(defun gc-pairs ()
  "Return (KIND KEY COMMAND CONTEXT LINE) for every pair in the guide."
  (with-temp-buffer
    (insert-file-contents (expand-file-name "doom-org-manual.org" gc-root))
    (let ((ctx "org") keys res end)
      (while (re-search-forward "^\\(\\*+\\) .*$\\|^:KEYS: \\(.*\\)$\\|{{{\\([ivr]?kbd\\)(\\(.*?\\))}}}\\|(~\\([^~ ]+\\)~)" nil t)
        (cond ((match-string 1) (setq ctx "org" keys nil))
              ((match-string 2) (setq ctx (match-string 2)))
              ((match-string 3)
               ;; keys belong together only when separated by commas
               (unless (and end (string-match-p "\\`\\(?:[,\n ]+\\|[\n ]*\\(?:or\\|and\\)[\n ]+\\)\\'" (buffer-substring end (match-beginning 0))))
                 (setq keys nil))
               (push (list (match-string 3) (string-replace "\\," "," (match-string 4))) keys)
               (setq end (match-end 0)))
              ((match-string 5)
               (when (and end (string-match-p "\\`[\n ]+\\'" (buffer-substring end (match-beginning 0))))
                 (dolist (k (reverse keys))
                   (push (list (car k) (cadr k) (intern (match-string 5)) ctx (line-number-at-pos)) res)))
               (setq keys nil))))
      (nreverse res))))

(defun gc-vec (key)
  "Candidate key vectors for KEY, graphical form first."
  (let ((g key))
    (dolist (r '(("S-TAB" . "<backtab>") ("RET" . "<return>") ("TAB" . "<tab>")
                 ("LEFT" . "<left>") ("RIGHT" . "<right>") ("UP" . "<up>") ("DOWN" . "<down>") ("ESC" . "<escape>")))
      (let ((case-fold-search nil)) (setq g (replace-regexp-in-string (concat "\\_<" (car r) "\\_>\\|" (regexp-quote (car r)) "\\'") (cdr r) g t t))))
    (setq g (replace-regexp-in-string "\\([CMS]-\\)+<" (lambda (m) (concat "<" (substring m 0 -1))) g t t))
    (setq g (replace-regexp-in-string "<<" "<" g))
    (delq nil (list (ignore-errors (kbd g)) (ignore-errors (kbd key))
                    (and (string-match-p "RET\\|TAB" key)
                         (ignore-errors (kbd (replace-regexp-in-string "-RET" "-<return>" key))))))))

(defun gc-lookup (key cmd)
  (while (string-match "\\`\\(?:M-\\)?SPC u \\(?:M-\\)?" key)      ; prefix arguments
    (setq key (concat (if (string-suffix-p "M-" (match-string 0 key)) "M-" "") (substring key (match-end 0)))))
  (setq key (replace-regexp-in-string "\\`\\(?:- \\)?\\(?:[0-9]+ \\)+" "" key)) ; numeric arguments
  (let (found)
    (when (string-prefix-p "\\ " key)   ; "\\ X" runs the stock key X
      (push (lookup-key (current-local-map) (kbd (substring key 2))) found))
    (dolist (v (gc-vec key))
      (let ((b (key-binding v t)))
        (when (numberp b)               ; too long: maybe a dispatcher
          (setq b nil))
        (when (and b (symbolp b)) (push b found))))
    (let* ((parts (split-string key " ")) (n (1- (length parts))))
      (while (> n 0)
        (let ((b (ignore-errors (key-binding (kbd (string-join (seq-take parts n) " ")) t))))
          (when (memq b gc-dispatchers) (push (list 'via b (string-join (seq-drop parts n) " ")) found)))
        (setq n (1- n))))
    (let ((want (gc-norm cmd)))
      (cond ((seq-some (lambda (b) (and (symbolp b) (eq (gc-norm b) want))) found) (list 'ok nil))
            ((seq-some (lambda (b) (and (symbolp b) (memq cmd (cdr (assq b gc-delegates))))) found) (list 'ok 'delegates))
            ((assq 'via (seq-filter #'consp found)) (list 'ok (assq 'via (seq-filter #'consp found))))
            (t (list 'BAD found))))))

(defun gc-open ()
  (find-file (expand-file-name "t.org" gc-dir))
  (when (= (buffer-size) 0)
    (insert "* TODO Alpha :work:\nSCHEDULED: " (format-time-string "<%Y-%m-%d %a>") "\ntext\n| a | b |\n| 1 | 2 |\n\n- item\n")
    (save-buffer))
  (goto-char (point-min)))

(defun gc-in (kind ctx fn)
  "Call FN with the buffer and state for KIND and CTX current."
  (pcase ctx
    ("agenda" (unless (derived-mode-p 'org-agenda-mode) (gc-open) (org-agenda nil "a")))
    ("colview" (gc-open) (search-forward "Alpha") (goto-char (line-beginning-position)) (org-columns))
    ("formula" (find-file (expand-file-name "f.org" gc-dir)) (when (= (buffer-size) 0) (insert "| 1 | 2 |\n#+TBLFM: $2=$1*2\n") (save-buffer)) (goto-char 4) (org-table-edit-formulas))
    ("capture" (let ((org-capture-templates '(("t" "t" entry (file "t.org") "* %?")))) (gc-open) (org-capture nil "t")))
    (_ (gc-open)))
  (when (equal kind "rkbd")
    (switch-to-buffer (get-buffer-create "*roam-test*")) (org-roam-mode))
  (pcase kind
    ("ikbd" (evil-insert-state)) ("vkbd" (evil-visual-state))
    ("kbd" (unless (equal ctx "agenda") (evil-normal-state)))
    ("rkbd" (evil-normal-state)))
  (prog1 (if (equal ctx "org")
             ;; try on the heading and inside a table
             (let ((a (funcall fn))) (if (eq (car a) 'ok) a (goto-char (point-min)) (search-forward "| a") (funcall fn)))
           (funcall fn))
    (when (equal ctx "capture") (org-capture-kill))
    (when (equal ctx "colview") (org-columns-quit))
    (when (equal ctx "formula") (org-table-fedit-abort))
    (when (bound-and-true-p evil-local-mode) (unless (equal ctx "agenda") (evil-normal-state)))))

(defun gc-run ()
  (let ((bad 0) (n 0) lines)
    (condition-case err
        (progn
          (require 'org) (gc-open)
          (evil-insert-state) (run-hooks 'doom-first-input-hook) (evil-normal-state)
          (when (fboundp 'global-corfu-mode) (global-corfu-mode 1))
          (dolist (f '(org-agenda org-table org-colview org-clock org-timer org-attach org-feed org-capture org-duration)) (require f))
          (dolist (p (gc-pairs))
            (pcase-let* ((`(,kind ,key ,cmd ,ctx ,line) p)
                         (r (if (or (string-match-p "mouse\\|\\`SPC : " key)
                                  (and (equal ctx "org") (member key '("<" ">"))) ; Speedbar frame
                                  ) '(skip)
                              (let (res)
                                (dolist (c (split-string ctx " " t) res)
                                  (unless (eq (car res) 'ok)
                                    (setq res (condition-case e (gc-in kind c (lambda () (gc-lookup key cmd))) (error (list 'BAD e))))))))))
              (setq n (1+ n))
              (when (eq (car r) 'BAD) (setq bad (1+ bad)))
              (push (format "%-4s line %-5d %-8s %-5s %-18s %-42s %s" (car r) line ctx kind key cmd (or (cadr r) "")) lines))))
      (error (setq bad (1+ bad)) (push (format "ERROR %S" err) lines)))
    (push (format "\n%d bindings checked, %d mismatches (Emacs %s, Org %s)" n bad emacs-version org-version) lines)
    (with-temp-file (expand-file-name "test/report.txt" gc-root) (insert (string-join (nreverse lines) "\n") "\n"))
    (let ((kill-emacs-hook nil)) (kill-emacs (if (> bad 0) 1 0)))))
(run-with-timer 3 nil #'gc-run)
