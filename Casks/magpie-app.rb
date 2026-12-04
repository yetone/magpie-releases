cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5679"
  sha256 arm:   "89f28cca1e40db1861ebe4ab9b9ae85e7de4e78ba1d91c8a556a0a289dc1901b",
         intel: "9404f6e7d4c79cf722930b580dfe3fd19914cfb878df14ab989a2470b8a05934"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
