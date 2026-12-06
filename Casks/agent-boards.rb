# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.8.2"
  sha256 arm:          "77cb1c96510f43022f80b6c3ddb64ff559b537491d3a804d696e3e1a57d28cff",
         intel:        "74fecba23488c79ee4f0abaa20dcf8d62a66a03aa25b4d6b23c9fb04ae12796c",
         arm64_linux:  "fcd212655c90c841a4e7d9271e0efbb8969790ced1dc389e7bb61ee27c68c09c",
         x86_64_linux: "2eb2a76b2fc03a74bfe80f3ba3cc81885a5004561327f98deaabac7d63df5e77"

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
