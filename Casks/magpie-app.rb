cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5921"
  sha256 arm:   "ae6bb84a5114d34d144ecb39cb16e2f60a06a1c29187b636bf004007b0041521",
         intel: "d94fe77902d28c424b8be69a12838ffd41a962de66e1a6ab532f8e6b5f1ca3f8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
