cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8137"
  sha256 arm:   "e3030f3f2f1e767b9a0e8c7d8cd6a55b3a8a8c5b5be344e852b6ecf15a5e1a15",
         intel: "40249dcfb55364a2f15377d848eeb05d3f36ca94d2c36278d1d3d55673504528"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
