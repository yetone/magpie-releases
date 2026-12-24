cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7442"
  sha256 arm:   "0b979bb91ab0a54f4413532d7f69c65c9ac5a4403d22f983339615006cbfa46e",
         intel: "10a5fd8f5c96f091b216117d1d5ecf8f8b89229819600bbaa105a7bdd86b0fd0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
