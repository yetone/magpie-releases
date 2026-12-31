cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8101"
  sha256 arm:   "30d808b4d33290e24b16c61c905afe57dc53d034cfbd7a78a0b73cd983904337",
         intel: "bce923c20c3b29be71cf911e2a2775659401ac0c088f7e2d98e9c5672a5a6a57"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
