cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5365"
  sha256 arm:   "7cd726c4ef0a334a6daf49ead3e212f469aa9e37792c088e3f4b43a0b069a8d3",
         intel: "7c0af05ee4b1ee91cd027cccaaf9ac440bb16fd73ed464488c700df952723730"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
