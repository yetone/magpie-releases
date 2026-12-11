cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6177"
  sha256 arm:   "57532c10afded5b921f51adbd6be13fa1d2dab89df390e7220d68f39d1094fe0",
         intel: "5cfe05a687c25b10948acd33da29f602744a4448f9b4aabd3c4b0c47db74f011"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
