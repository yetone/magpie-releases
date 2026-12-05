cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5759"
  sha256 arm:   "32cecb160e58b870ab00e04109b45927d0ba2d9b3a775aadc868e14208b1f20f",
         intel: "826ca7987693e245be532b3c1d0bd4589dbc3cc008d89af5a878c63c0fff9dd0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
