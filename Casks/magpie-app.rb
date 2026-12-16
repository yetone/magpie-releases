cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6639"
  sha256 arm:   "475d17d29c4937d3b8982b31f399d6ac43c2c3d8631e6ff249daebdff6f78499",
         intel: "c62e51568e08058dfc5504546af7b52cd465bf283430c8521c005bee6dc03f37"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
