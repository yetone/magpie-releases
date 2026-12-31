cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8165"
  sha256 arm:   "c4149c78b8defd411acf60ffa07f39fb66ab3f3460e45061325f5dd357c90d36",
         intel: "8ea4c535972afe112ad0163930c93e250b0a8d17ceebeda8e24546781aeacd21"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
