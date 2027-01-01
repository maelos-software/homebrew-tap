# Maelos Software Homebrew tap

Apps and tools from [Maelos Software](https://github.com/maelos-software), for installation with
[Homebrew](https://brew.sh).

| App                                                                       | Name                |
| ------------------------------------------------------------------------- | ------------------- |
| [Airfoil Reconnect](https://github.com/maelos-software/airfoil-reconnect) | `airfoil-reconnect` |
| [UltraFine Wake](https://github.com/maelos-software/ultrafine-wake)       | `ultrafine-wake`    |

Homebrew asks you to trust an app from outside its own catalog once. Use the name of the app you want.

```bash
brew tap maelos-software/tap
brew trust --cask maelos-software/tap/airfoil-reconnect
brew install --cask airfoil-reconnect
```

`brew upgrade` installs new versions.

Problems with an app belong in the app's own repository.
