cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7886"
  sha256 arm:   "e6866a55cfc3f0cb77577b100a568c5d2a082760fe9c8b8e06983d7c119b779a",
         intel: "8754e4f0a0651e83697bc3cecced7430a9c8ce2ef4cabdf1b86fe3ca2f8d5f72"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
