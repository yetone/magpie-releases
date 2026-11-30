cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5212"
  sha256 arm:   "3b657bc1a9ec253a97c89592765966c1addb02b3cfcb68f0b4a32874b4f7aef3",
         intel: "e817601072a035c6c5107dcfc824d2dbcd901d76a67c19238268b8a352817a91"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
