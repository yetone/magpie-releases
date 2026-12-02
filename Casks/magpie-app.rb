cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5417"
  sha256 arm:   "64bd6a5b26d7d4cd7357767db8d064df6ee9d166652a341638bace6bd2a592cd",
         intel: "fcb3f734ce55f1df28af2e2bd36e87d8e0fc1e6417dfd3ee53058285fd51f088"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
