cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6498"
  sha256 arm:   "63894d7c3151a1a117f187ad43d6518701e1580ff69d78bfbb400f9d9d9f846c",
         intel: "03dd765ddae5067917cc856d163c6db7b30e7a5da9708e629ce864d5f0e7ec67"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
