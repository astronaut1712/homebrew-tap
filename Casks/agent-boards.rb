# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.6.0"
  sha256 arm:          "ed1d5e5810731873607afbbf3feec6f9e3b81c5a1f0bc1079605ae246d3a9f64",
         intel:        "7cbb5127e3a944229e6dc08595fbf3e992ad492d4a14add40e82e20258e383e9",
         arm64_linux:  "d03179f9c7b87019c3a8f04cc3d93cac2f96ea654989229011d1f57fc56cc033",
         x86_64_linux: "42fe1752eb370e11bb31597788c5078686f9b5907bb08df50a3ce0d188eb0124"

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
