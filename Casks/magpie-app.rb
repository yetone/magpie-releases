cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7172"
  sha256 arm:   "9c6299f3481f795343018aa038dac80b740b1b0f9083195739b21c372c6499c2",
         intel: "2b1fc48b0a8737b5ecb38e81896e949fd9c02730631ea38668931cd57f273165"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
