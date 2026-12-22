cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7062"
  sha256 arm:   "e2f730dd2fc3bc4d56ff7063b0b06a27215ddb1f554b1fec518c625f167b7b72",
         intel: "6ab42f998fd64362e6a04261fee411a7de7e863c9810b225641b25960b75ab9d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
