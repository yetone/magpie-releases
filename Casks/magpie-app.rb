cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6341"
  sha256 arm:   "e8cd42807d8ed53145562177dafefe2c727b5a12d451b575839432e4a0868433",
         intel: "c7c770f607142e83d357d4d73587fe7d967a3ba99127f8e9374823240297a0b8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
