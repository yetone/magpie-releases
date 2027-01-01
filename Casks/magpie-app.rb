cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8202"
  sha256 arm:   "e120671e91fc5310e5066e4949cd65fe4a8c697025e32aafde71e06865aeec7a",
         intel: "13fbfd011a368704e594bc038052108ff5121c0862a4733d51c73753c7cce995"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
