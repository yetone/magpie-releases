cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6996"
  sha256 arm:   "a37bb497151e2721b6161759eead8d3e45a528c7caabaa4dbee7fc4c60fd0dd4",
         intel: "b120a21e4e75270999518de57bb065c23ae6434b0e05a2e5ba15a1c6e7c34eb5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
