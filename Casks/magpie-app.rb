cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6020"
  sha256 arm:   "c4d7071c5aa486014af28abeb543db72a753e4b05635a95ab30cddc80e5ec411",
         intel: "8e25d82fbb76887de4a7d6d6a902b0187b0a664b8824bf74d0b3bf400024447e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
