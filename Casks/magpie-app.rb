cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6851"
  sha256 arm:   "f793ec958b79a578f5c03eacf5648ac0de781cab0bdac36953beaf5277b423fe",
         intel: "a074ea66136395c73763bb7eed72e890cabe3c5da6c27367f2f407d5250b7c7e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
