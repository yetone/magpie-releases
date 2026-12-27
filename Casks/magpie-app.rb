cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7802"
  sha256 arm:   "9b6bfaeb00c123b58ff68c94aa37b6c2817141375fc3800a72e5ad59ce94279e",
         intel: "945a4d33c653a6bbc929dd3e322c543e22dceff0104c8ba09ec2f5cda4f07912"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
