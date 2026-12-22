cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7064"
  sha256 arm:   "6fa9d677eed6e73f2a56602537267a57ad3de483cb4096db019650b3eb183f0b",
         intel: "92c845b2ab08edeb31e100c9b528cd5eac79451f0c0188dc1555b42980d54e78"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
