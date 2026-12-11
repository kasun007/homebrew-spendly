# Homebrew tap for Spendly

[Spendly](https://github.com/kasun007/Spendly) is a private, offline-first expense tracker for macOS.

```sh
brew install --cask kasun007/spendly/spendly
```

Update with `brew upgrade --cask spendly`. Remove with `brew uninstall --cask spendly`
(add `--zap` to also delete your Spendly data; make a backup first).

The cask in `Casks/spendly.rb` is updated automatically by `npm run brew:publish` in the
Spendly repository whenever a new version is released. Don't edit it by hand.
