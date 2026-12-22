# Kickflip for Mac

Race across rooftops, dodge traffic and fight through crowds as a skateboarding crocodile. Play offline, or join the optional distance leaderboard in the garage.

**macOS 14 Sonoma or later · Apple silicon and Intel**

## Build and play with Homebrew

```sh
brew install artemovbasil-oss/games/kickflip-source
kickflip
```

The formula downloads the game resources and Swift source, then uses the Mac’s own compiler to build the app. It requires Apple Command Line Tools or Xcode. If both are missing, run `xcode-select --install` first.

Run `kickflip` from Terminal to open the game. Homebrew keeps this build in its own directory. You can keep the running app in the Dock.

Quit the game before updating.

```sh
brew update
brew upgrade artemovbasil-oss/games/kickflip-source
```

To remove the source build, run `brew uninstall artemovbasil-oss/games/kickflip-source`.

## Alternative · prebuilt universal app

The original cask is still available. Pick one installation method and close any other copy before switching. If you installed the ZIP manually, move that copy aside before installing the cask.

```sh
brew install --cask artemovbasil-oss/games/kickflip
```

The prebuilt app uses an ad hoc signature and has not been notarized by Apple. macOS may block its first launch. See [Apple’s guidance on opening apps](https://support.apple.com/102445).

Update with `brew update && brew upgrade --cask artemovbasil-oss/games/kickflip`. To remove the cask, run `brew uninstall --cask artemovbasil-oss/games/kickflip`.

## Downloads and privacy

[GitHub Releases](https://github.com/artemovbasil-oss/homebrew-games/releases/latest) hosts the **Kickflip-Source** archive for the formula and the **Kickflip-Mac** ZIP for the cask. Homebrew checks each against its own SHA-256.

Joining the leaderboard publishes a generated alias, best distance, completed run count and medal ranks. You can remove your entry from the leaderboard in the garage before clearing local game data.
