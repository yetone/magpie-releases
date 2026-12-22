cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7045"
  sha256 arm:   "ad13267eb0179eedd996dc0513a54751ca9a2a8dba6cc415347001d6700ad359",
         intel: "64dbe9b83e2f79a9879b2b76555e89e9b74c33ff451258345db9e969d5a75b02"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
