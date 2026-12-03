# Written by packaging/homebrew/render.sh in astronaut1712/agent-boards for each release.
cask "agent-boards" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "apple-darwin", linux: "unknown-linux-musl"

  version "0.8.1"
  sha256 arm:          "59a179a4a522211687fff6559e85a50e1be996fd8f5c99592d597438c959be4d",
         intel:        "c8588895dce3681c2d7ad747a8af52b3790c6db4ba984221d82b5807d20767b5",
         arm64_linux:  "30f35bc7674269bde9b3aacad07622f36451ee1e626415213c85454a87aa531e",
         x86_64_linux: "158e990ad6981fcc3f9607af85499adda194ca8da65cfdd6bf0423750195c1f7"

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
