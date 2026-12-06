# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-notch" do
  version "0.8.2"
  sha256 "dd37552fe4553843d0be5b33d524eb62a1f9c7d0915ce876119f9d03050ab051"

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
