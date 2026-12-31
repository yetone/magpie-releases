cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8149"
  sha256 arm:   "f2a857065c7563b3504e327b2994599c42650909005dffce7272324a56d5481b",
         intel: "1c7a23edc7e93810488d9395b24725d735ecdd3d255ac86740fddca342fbe806"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
