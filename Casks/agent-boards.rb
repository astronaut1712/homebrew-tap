# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.9.0"
  sha256 arm:          "892d155f88b7c3863e16bb77c7b6a896dbb0b5bc1a2c2c88ed40c0ed7e7a45aa",
         intel:        "d1a99a9b13176e7825ceaad7e96d229a8b927d66dcb58dcb1e37e14c9462b601",
         arm64_linux:  "7dd2418c1b77d20a4601ea9fc6b7835d58a1cf6b31215856ed1ff1c63a6af607",
         x86_64_linux: "1ebbfb64c59ecb843e25bd63ff3d329e8b09ea1f50a7a29ba112d5dc90b76158"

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
