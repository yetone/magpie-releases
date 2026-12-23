cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7165"
  sha256 arm:   "d71733da02a50e6de2de845031d3001f1bb571de4589974dcb3cc7c223c51ecb",
         intel: "9ee3b509d5b1b2eb2fa882abc131a4478d81d827a825c5efc85cb5b0b73de104"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
