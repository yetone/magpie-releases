cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6988"
  sha256 arm:   "d0dca80b013da1475f0bda02cd4a0f6485dd92e8afde438d03c05f378058583a",
         intel: "702816e1d850d920769890011e156c1f3f2531d47d196ced884f105016d8dc49"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
