# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-notch" do
  version "0.9.2"
  sha256 "916bb3c2fbd6f702b18c5d9e6f67d5a642edce489c38cf4f327c11c40b19e934"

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
