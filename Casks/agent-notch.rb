# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-notch" do
  version "0.9.1"
  sha256 "8ac2f8bd388f53d39ed6f97c6c181f340944b0a8ec643b2a2fd637f9b4cc4d67"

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
