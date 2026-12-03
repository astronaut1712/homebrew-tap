# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-notch" do
  version "0.8.0"
  sha256 "511e63d2ca9317a9fe43d19ffe9294bf300af818b916d9ad23b1e50b9c820da4"

  url "https://github.com/astronaut1712/agent-boards/releases/download/v#{version}/AgentNotch-macos.zip"
  name "Agent Notch"
  desc "Shows the running AI coding agents in the notch"
  homepage "https://github.com/astronaut1712/agent-boards"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on cask: "astronaut1712/tap/agent-boards"
  depends_on macos: :ventura

  app "AgentNotch.app"

  uninstall quit: "dev.agent-boards.notch"

  zap trash: [
    "~/Library/Preferences/dev.agent-boards.notch.plist",
    "~/Library/Saved Application State/dev.agent-boards.notch.savedState",
  ]
end
