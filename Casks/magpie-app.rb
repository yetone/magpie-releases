cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8284"
  sha256 arm:   "6b0197abfe7df5cf76346f67b600580d7eb90e75fc64fa958373f593a44ff433",
         intel: "bf5dfda2da38cd394757cb6dd40f833a25651738a12951cb52789507223aebef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
