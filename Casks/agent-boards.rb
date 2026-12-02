# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.7.0"
  sha256 arm:          "c6b5df8533f1f99178bbbc20dcab518b943f3086397d4315e995de564395bfc7",
         intel:        "aed1201f482833ddf786bcf206186eb3b50a8ac70b301c19cb10dbec43a8e03d",
         arm64_linux:  "e17a5e65811f09b5ad4962a5b434d6f6153bfee786274e0f8a45e6e3a85120ac",
         x86_64_linux: "a1e2ebd97b406d2b712e480814b327b759e20f73530d93f7d90b929ec3020714"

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
