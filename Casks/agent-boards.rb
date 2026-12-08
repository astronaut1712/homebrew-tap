# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.10.0"
  sha256 arm:          "9b17d14d54eb86347eed72f9c603765ce7a661ac15d83998b978d998b8a143af",
         intel:        "4586d077882653471a37c2c78ce384279212f31ba46602b410a9022a1c77ac8d",
         arm64_linux:  "886c69bb9d6adaa8c006312bfec292637e314cfd1e1f544b9a1884bcb322fd95",
         x86_64_linux: "dc9717aec228804c8e88de7f1729db8cd7f2309eef1084f38dd6f54574e278d1"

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
