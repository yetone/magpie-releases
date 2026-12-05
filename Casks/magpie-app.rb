cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5774"
  sha256 arm:   "3d16b0c7a3be696a96805db8e4557a9b1dadce7b5aacdbc54c3743ebccdceff1",
         intel: "a5b6019529a1982314264974975ee7c5b1f51ef0c674ff9b8c748fd8a824a9df"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
