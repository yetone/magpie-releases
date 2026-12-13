cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6361"
  sha256 arm:   "bca76ed5a34ad23ea407b231da71fd90aa91d951b0093b449139853d43684438",
         intel: "0316e4625d1eee860f73397632b8476d2d962518fdcab3a80e01ddbe879165ff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
