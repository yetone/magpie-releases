cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6130"
  sha256 arm:   "9337769aabc13cca65ecc35d6f830ec2964d508663a230efc11518ba06687642",
         intel: "b7e09a08947e17bb7a43443e34a1a24b5a6feaecfb89e791d47667e6bbaaea8e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
