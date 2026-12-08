# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.9.2"
  sha256 arm:          "bb9c15427d2dd4b719f0eff658e9ab22df504286fdaa8a4ec9da97e5e20298c5",
         intel:        "98280a91a70af010bcab33f7859226e1c1929470f9c3263961fc4a915f00a70b",
         arm64_linux:  "7d2c62982707e5bf6dc68e3cfa01e0155779ecde06d1af5c9d7871adb815a4ee",
         x86_64_linux: "fd52b7d7e656160418d52aa0aa35689668ee973f3d70fe76ebc051a584fc9515"

  url "https://github.com/astronaut1712/agent-boards/releases/download/v#{version}/agent-boards-#{arch}-#{os}.tar.gz"
  name "agent-boards"
  desc "Dashboard for the AI coding agents running on your machine"
  homepage "https://github.com/astronaut1712/agent-boards"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "agent-boards-#{arch}-#{os}/agent-boards"

  zap trash: "~/.config/agent-boards"
end
