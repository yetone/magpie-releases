cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6543"
  sha256 arm:   "15860a8e5c2871ace522731491e1c0a97f5bad62bfabf78dcdcf33033a7a2042",
         intel: "d7af27f4ac2d5b5ff9cca568ea08cf090e9d1bbb74ff86568aca9f1db2bf204e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
