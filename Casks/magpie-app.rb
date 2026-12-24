cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7440"
  sha256 arm:   "ad7ef84891fa5fdd6943f212f75b86e24a24a636b09195c126187aa8f761e68a",
         intel: "13cbdd6a38fc9f4e6d65a0ac691a08e3a7d5e132aa84d6cb4d6b363c1af3245a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
