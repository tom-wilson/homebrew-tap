# Homebrew Tap

Homebrew casks for Tom Wilson's apps.

| App | Install |
| --- | --- |
| [IP Checker](https://ipchecker.app) | `brew install --cask tom-wilson/tap/ip-checker` |

If Homebrew refuses to load a cask because the tap isn't trusted, trust the tap first:

```sh
brew trust --tap tom-wilson/tap
```

## Adding an app

Add a cask to `Casks/`, named after the app, and a row to the table above. Check it with:

```sh
brew style Casks/<name>.rb
```

## Updating a cask

When a new version is released, update `version` and `sha256` in the cask. Get the checksum from the cask's `url` for the new version:

```sh
curl -sL <url> | shasum -a 256
```
