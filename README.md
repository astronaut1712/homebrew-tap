# Homebrew tap for agent-boards

[agent-boards](https://github.com/astronaut1712/agent-boards), the dashboard for the AI coding
agents running on your machine, and its notch app, from their releases:

```sh
brew install astronaut1712/tap/agent-boards
# with the notch app (macOS)
brew install --cask astronaut1712/tap/agent-boards astronaut1712/tap/agent-notch
```

The casks follow each release: agent-boards' release workflow writes them
(`packaging/homebrew/render.sh`) and pushes them here, so a change made here directly lasts
until the next release.
