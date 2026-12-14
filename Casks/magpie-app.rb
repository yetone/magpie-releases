cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6447"
  sha256 arm:   "eb0b99d2bba8e93e605b10bc3ea432634d19b4d7809499ecaa7a9b13afc509da",
         intel: "3f397b459691d275a5d66d91c7c4d22c9eeb3873aa4225bfe4c68a3f351a0dce"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
