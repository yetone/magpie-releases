cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5815"
  sha256 arm:   "0742aefc91230322e733bf1f42c9d1b5d9680f8191d4c8a24a7c8cea36c73dd0",
         intel: "97fa2c16ee3302b42df1af143861219436789226c1643c9bfc72e86011a53df7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
