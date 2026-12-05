cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5740"
  sha256 arm:   "1452e63c4e7285ae65d9d38c8e263eb5293181bb81e45fdb0501e1b7e66f9339",
         intel: "38ca09f0851f1105146b6eb82dfd9df44b3fe110c4496f0474057825b3c52e9a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
