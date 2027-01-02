cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8245"
  sha256 arm:   "83c9091aef65f51c63aab4df799fda5bb69d64eb522af8271b920a35349f8f4e",
         intel: "7a25ce53efeb2a7d55478f9ad7e0abff8a5f1fc1ac0772d154e3c22f77f4fe66"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
