cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6493"
  sha256 arm:   "2af6abfa4cc60e6a12a872534827be78742289148bbcf9d429c12dbc79e6352d",
         intel: "fcfe7adb0f93c39cdad92928f804f2adfe9554eb5e2e3656aba9e7f80d75e745"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
