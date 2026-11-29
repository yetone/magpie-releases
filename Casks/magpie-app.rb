cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5119"
  sha256 arm:   "3fee7179618d8a67d22b507ee106a97d17985882d40f3eb4a350f60641a9ae7e",
         intel: "c80765a50521c221af7d0d412a23f76c4b6c581859125b464accba4e1aa86889"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
