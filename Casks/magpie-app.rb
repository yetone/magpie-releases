cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7621"
  sha256 arm:   "de65ba62961b7145bf69ee6810aa303a0cd607cefb423fa5df05ed02164cdb31",
         intel: "74e6bb57b61868e06ccb4b316b95fd19f3e84f620e18b8040086d9b8f3c1db89"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
