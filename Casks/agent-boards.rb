# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.11.0"
  sha256 arm:          "29e81519b50d057318d85603cf65b186b28bc7f92e33e3b39b2518ecfd9b796b",
         intel:        "a9fd1d3deeb679c13b3ced350c668e9b790a8bb7ff68d673817fc73e96ea2dfa",
         arm64_linux:  "25b64c30758cffb4d6b1122dd9911f7cc7ac40f76fbfc2bb44701cc66bfcf76e",
         x86_64_linux: "678e97a49bdf78981ead9dc7127995c5d95f02345cc7aaf928c422cb61f3510b"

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
