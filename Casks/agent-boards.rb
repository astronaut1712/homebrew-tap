# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.9.1"
  sha256 arm:          "4522e9fbc0f553ccce6e0386a70a0aa6f3325bf5dcea0ca4227644d883509bcf",
         intel:        "6e12ad9d2af8ff59db4797db7cbd152499b5a5ca4bf74dbd4bd1e15979d06c92",
         arm64_linux:  "c1a04a4c91473adc431a0a9a1f83d31a226a91d745e2c041d24a283be846bd0e",
         x86_64_linux: "101846df41143b569526a112b275251b0c341ffb8559175b72297455ad9a4b7b"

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
