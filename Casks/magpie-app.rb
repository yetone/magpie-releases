cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7717"
  sha256 arm:   "6725f5b589e271e99ed50a7486f1214591dcac340d39c8dfc7bac439de572c4d",
         intel: "41c64fa7001cfc6b51ae7d84a771b25bf459e162554d544245195eb8f5999e48"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
