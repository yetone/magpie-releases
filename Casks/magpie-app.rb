cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8189"
  sha256 arm:   "05b59f5958edd4016478b2dc04c4d7f235588a5cf183d27d025e2b4a5bf267c7",
         intel: "67898776c3653b7cf4de09689145ec5778b22123de95783034e07e30e883857a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
