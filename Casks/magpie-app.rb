cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6554"
  sha256 arm:   "3f8025225cb93b941a5ae27902bb3bffaea5acfff2512b4f58f0b4ff57fc02c2",
         intel: "c3d620848cc6b13e329604279914512e5440a6eb382cea38553aaa4ad8821981"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
