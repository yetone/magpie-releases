cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6585"
  sha256 arm:   "5a66da9ba5d43d1089077e7189df00cb5d53ba610a7d0b988a263b07f0c8a9af",
         intel: "af30c1988afe3f25935670cfcf9f828d72cb4c2660f9e1ca4a31d51c2c4dde66"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
