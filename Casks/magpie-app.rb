cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5372"
  sha256 arm:   "f6be79291fe45f7464972763e15e27b67ae32a3a591ed303c5da0cb6845ee703",
         intel: "d741f4bcec56ab87ad459d91405d1798dbba4661b802ad83be2e45adf39b404e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
