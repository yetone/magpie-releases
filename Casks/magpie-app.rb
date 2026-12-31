cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8153"
  sha256 arm:   "af5dfa05be620494223d64c1caade4362417e31c1ce9b51db69547e28547204a",
         intel: "2b8a4448f1efdb6039834472d15ea17f6033cc5d237554b8b78d24780ae0b366"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
