cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7235"
  sha256 arm:   "6d9f4cf75726ceb24e258406f7f45b064576cac76f48cea7a79f9093ee27c50f",
         intel: "c1c26fb2d918d2248ccfba9e3a1a7f8e8f7e69a0c98439000c0564153b282e2e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
