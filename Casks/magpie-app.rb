cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7352"
  sha256 arm:   "38ddee2916361d54beede405a1f2671e14b5609cc00479d4a76912b7f17aafa6",
         intel: "041b6e20db7ecbc853e5c6e8e0f253abd58cd2c82f415fd225ec69a8ad45b566"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
