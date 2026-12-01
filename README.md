# Tabula Homebrew tap

Tabula is available for **Apple silicon Macs running macOS 13 or later**.

```sh
brew tap myan-developments/tabula
if brew command trust >/dev/null 2>&1; then
  brew trust --formula myan-developments/tabula/tabula
fi
brew install myan-developments/tabula/tabula
open "$(brew --prefix tabula)/libexec/Tabula.app"
```

In **System Settings → Privacy & Security**, enable Tabula under **Accessibility** (called **Device Control and Data Access** on some versions of macOS). Quit Tabula from the menu bar if it is already running, then start it as a login service.

```sh
brew services start tabula
```

Use `brew services info tabula` to check the service and `brew services stop tabula` to stop it. For shortcuts and configuration, see the [Tabula repository](https://github.com/MYAN-DEVELOPMENTS/tabula).
