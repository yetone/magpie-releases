cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6923"
  sha256 arm:   "03247af51434dead5b878f1585b12a0e48908d988389428d60d4be38dc4316c7",
         intel: "e96a8b437a5915817b9bd3b6367550b89964d6aa50b56196627955b436cb6614"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
