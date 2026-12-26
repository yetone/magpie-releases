cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7714"
  sha256 arm:   "398310337360b33d994e30e47eb5cb4e2c8e482d46afa92d00b6de02a068fd49",
         intel: "3b333b1ac58f374b3faff88e6ce9c3841034e7267bd45956e0b042838afdb017"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
