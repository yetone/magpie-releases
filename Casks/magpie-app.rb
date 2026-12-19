cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6837"
  sha256 arm:   "f0d74fa5c0ca7b75857a9ff07f1a77b06f33513f02cc7332cb5cb524b820031c",
         intel: "5ceebaa899815db1c0fd1ecce6c6a66cd8cc794524be47646baa886d3b5fef22"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
