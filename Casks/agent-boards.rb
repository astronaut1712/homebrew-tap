# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.8.0"
  sha256 arm:          "29e9ccea6371a13a6e7accbc2a8897cdfea1f3725b9e9d0a249e364c5da72a43",
         intel:        "309b1d621975506d7a268504544567e8f9406988c0980aa91984b86e158dfb36",
         arm64_linux:  "71fe823d25a72e6457e980f8f42c0f155e1a269eea99eda2d69b371b56bed188",
         x86_64_linux: "91b43be12601a94debae04ef9825230f647bd9064f1e87c03771a443baf63695"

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
