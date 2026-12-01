# Tabula Homebrew tap

Install Tabula on an Apple silicon Mac.

```sh
brew tap myan-developments/tabula
brew install myan-developments/tabula/tabula
open "$(brew --prefix tabula)/libexec/Tabula.app"
```

If Homebrew asks you to trust the formula, run `brew trust --formula myan-developments/tabula/tabula` and retry the install. Grant Tabula Accessibility in System Settings, then quit it from the menu bar before starting the service.

```sh
brew services start tabula
brew services info tabula
brew services stop tabula
```

Run the service as your macOS user. For shortcuts and configuration, see the [Tabula repository](https://github.com/MYAN-DEVELOPMENTS/tabula).
