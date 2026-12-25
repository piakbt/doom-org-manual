# The Org Manual for Doom Emacs

The full [Org Manual](https://orgmode.org/manual/) (release 9.8.13, the version
that Doom installs), adapted to Doom Emacs with its default Evil (Vim)
bindings. It is a reference. To learn Org from the beginning, start with the
short companion, `doom-org-guide`.

**[Read the manual](chapters/README.md)** here, one file per chapter, or
**[as a website](https://piakbt.github.io/doom-org-manual/)**, with everything on one page.

What differs from the original:

- Keys are Doom's. Where Doom has no shorter key, the stock key is kept.
- Notes marked **Doom:** explain where the behavior differs.
- Installation, activation, conventions, conflicts and terminal use were
  rewritten.
- New chapters: [settings that Doom changes](chapters/22-settings-that-doom-changes.md),
  [known problems](chapters/23-known-problems.md), and a
  [command index](chapters/24-command-index.md) with the key of every command.

Long parts that do not depend on Doom, such as export backends, publishing and
the hacking appendix, are the original text with only the keys changed.

## Tested against a real Doom Emacs

`test/check-bindings.el` reads every key and command pair from the manual and
looks it up in a running Doom, in the right buffer and Evil state. The last run
is in `test/report.txt`: Emacs 29.3 in a terminal, Org 9.8.13, Doom `49213b4`
with modules `e32ae69`, default modules plus `+roam`. A few modules unrelated
to Org were disabled for the test. Keys mentioned without a command name are
not covered by the test.

To check the manual against your own setup:

    test/run.sh

## Related guides

- [doom-emacs-guide](https://github.com/piakbt/doom-emacs-guide): Doom Emacs itself: a tutorial and a reference
- [doom-org-guide](https://github.com/piakbt/doom-org-guide): Org mode in brief
- [doom-org-roam-manual](https://github.com/piakbt/doom-org-roam-manual): Org-roam, linked notes

## How this was made

The original manual is the work of the Org mode developers. It was adapted by
Claude Opus 5.6, an AI model by Anthropic, at the request of
[piakbt](https://github.com/piakbt), on 24 December 2026.

- **Adapting.** Keys, defaults and setup steps were replaced using Doom's source
  code and a running Doom.
- **Checking.** A script went through 408 pairs of key and command: 402 match a
  running Doom, 6 cannot be tested this way and were skipped, none is wrong. A
  deliberately wrong entry was caught, so the script does find mistakes.
- **Not checked.** Mac and Windows keys, keys mentioned without a command, and
  the long parts that do not depend on Doom.

It has not been proofread from start to end by a person. If you find a mistake,
please open an issue.

## Building

The source is `doom-org-manual.org`. This regenerates the web page and the
chapters (needs Org 9.7 or later):

    emacs --batch -l build.el

## License

GNU Free Documentation License 1.3 or later, like the original. See `LICENSE`,
and the sections "Copying" and "History" in the manual.

This is an unofficial, modified version. It is not published or endorsed by the
Org developers, the Free Software Foundation, or the Doom Emacs project.
