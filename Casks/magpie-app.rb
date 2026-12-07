cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5907"
  sha256 arm:   "0512ed4fcfe955acc4356c445bb57ff2326c9443d53b582eb73e8eeb26448528",
         intel: "205dfccb72e74d52f6bd6ebd640a22da225076c6be8b9bd90b7daa6c64791720"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
