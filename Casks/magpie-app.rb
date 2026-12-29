cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7966"
  sha256 arm:   "d20bdae3508ab4ae4c6fc5aeb43307f27754bc8e54c12814f28736dcec2bd427",
         intel: "10fa8c885c35b76950f7f83a83ccb5d22376c201a24dbbd3dc3fe93b6ec24ce5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
