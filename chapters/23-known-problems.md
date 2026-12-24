<a id="known-problems"></a>

# Known problems

-   **&ldquo;The mark is not set now, so there is no region&rdquo;:** Text objects used directly with an operator, such as <kbd>d a R</kbd> or
    <kbd>y a R</kbd>, fail with this message until a mark has been set in the
    buffer.  Go through Visual state instead: <kbd>v a R d</kbd>,
    <kbd>v a R y</kbd>.

-   **&ldquo;Wrong type argument: number-or-marker-p, nil&rdquo;:** All Org text objects fail with this error on Emacs 29.  There, Doom
    compiles the `evil-org` package against the older Org that is built into
    Emacs, not the one Doom installs.  Delete the compiled file and restart
    Emacs (repeat this after `doom sync` rebuilds the package):
    
        rm ~/.config/emacs/.local/straight/build-*/evil-org/evil-org.elc

-   **A key is missing or does something else:** Bindings depend on your modules.  This manual assumes the default
    `init.el` (Evil, Vertico, Corfu, `:config default +bindings`).  Some
    modules and packages take over single keys.

-   **A stock key from another tutorial does nothing in the agenda:** Put <kbd>\</kbd> before it, see [Commands in the Agenda Buffer](13-agenda-views.md#commands-in-the-agenda-buffer).

---

[← Settings that Doom changes](22-settings-that-doom-changes.md) · [Contents](README.md) · [Command index →](24-command-index.md)
