cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8213"
  sha256 arm:   "5083f2a6d8558042614a3103ac0818e9ce07ca04d883e6097d8b9ec95c341690",
         intel: "e1912f74ebf88c737a45a699e69c9cd0be20ebfa0ba839528a7ed392279e35c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
