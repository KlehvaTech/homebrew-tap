# Klehva Tech Homebrew tap

Mac apps from [Klehva Tech](https://klehva.com/#mac-apps).

| App | Install | Needs |
|---|---|---|
| [Tappy](https://tappy.klehva.com): trackpad edge controls | `brew install --cask klehvatech/tap/tappy` | macOS 13 or later |
| [Kestrel](https://kestrel.klehva.com): Mac health, files and clean-up | `brew install --cask klehvatech/tap/kestrel` | macOS 26 or later, Apple silicon |
| [Lense](https://lense.klehva.com): voice assistant that uses your Mac | `brew install --cask klehvatech/tap/lense` | macOS 15 or later, Apple silicon, your own Anthropic API key |
| [Clockee](https://clockee.klehva.com): flip clock screen saver | `brew install --cask klehvatech/tap/clockee` | macOS 14 or later |

Tappy, Kestrel and Lense offer new versions themselves. To upgrade one with Homebrew instead, run `brew upgrade --cask --greedy <name>`. Clockee does not check for updates, so upgrade it with `brew upgrade --cask clockee`. Every app is signed by Klehva Tech Limited and notarized by Apple.
