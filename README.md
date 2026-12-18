# homebrew-tap

Homebrew tap for [AI Usage Widget](https://github.com/exendahal/ai-usage-widget), which shows your Claude and Codex plan usage on your menu bar or panel.

## Install

macOS (Apple silicon and Intel):

```sh
brew install --cask exendahal/tap/ai-usage-widget
```

Linux (x64):

```sh
brew install exendahal/tap/ai-usage-widget
```

On Linux the program needs `libicu`, which desktop distributions normally include.

## Update and remove

On macOS the app updates itself; on Linux, run `brew upgrade ai-usage-widget`.

To remove it, quit it, then run `brew uninstall --cask ai-usage-widget` on macOS or `brew uninstall ai-usage-widget` on Linux.

## How this tap is updated

Each stable release of AI Usage Widget rewrites `Casks/ai-usage-widget.rb` and `Formula/ai-usage-widget.rb` here from the release's checksums. Changes made to them by hand are replaced at the next release; change the `homebrew` job in the widget's [build workflow](https://github.com/exendahal/ai-usage-widget/blob/develop/.github/workflows/build.yml) instead.
