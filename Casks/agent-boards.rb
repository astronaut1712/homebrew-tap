# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.7.1"
  sha256 arm:          "2460b7dd689d4ad65e518676ece705127a301b7c6facd8f304df777ec61bb38f",
         intel:        "b357c74003185f640f2f683ad9c3a4ac0351eac406372a0dd7d7106961fdc48e",
         arm64_linux:  "84896c1a037593ca36c1bb3152b62d9eb0762490f53da2dd5774d94a9231be14",
         x86_64_linux: "de4bace861c3d2648265821726598c2b673bf2a91ec76a39322a9012767ac6ff"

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
