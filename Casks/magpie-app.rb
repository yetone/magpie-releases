cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7246"
  sha256 arm:   "f5b29bfce96b172364c6ddd97389979f5733966aeee78b98c3f1eff35bc7797d",
         intel: "5db499ae515e806aedb2d8b81957570f3c1df0ca0b88395abf19a34ab956d80b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
