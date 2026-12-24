# Bydyk Homebrew tap

[Homebrew](https://brew.sh) cask for [Bydyk](https://github.com/Bydyk-Space/bydyk-app),
a local-first task manager and calendar. Apple silicon Macs only.

```sh
brew install --cask bydyk-space/tap/bydyk
```

Bydyk updates itself (Settings › General › Updates), so `brew upgrade` leaves
it alone; `brew upgrade --greedy --cask bydyk` updates it through Homebrew
instead. Remove with
`brew uninstall --cask bydyk`, or `brew uninstall --zap --cask bydyk` to also
delete your Bydyk data (the encryption key stays in the login keychain under
"app.bydyk"; delete it in Keychain Access if you want it gone too).

## First launch

Bydyk is not notarized by Apple yet, so macOS refuses to open it the first
time. Allow it once in **System Settings › Privacy & Security › Open Anyway**,
or run:

```sh
xattr -dr com.apple.quarantine /Applications/Bydyk.app
```

## How this tap is updated

Each release of Bydyk-Space/bydyk-app updates `Casks/bydyk.rb` (version and
checksum) from its release workflow, through an org GitHub App installed on
this repository only. Changes to anything else in the cask are made here by
hand.
