cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6693"
  sha256 arm:   "28529c537f643655fecb91e6ba76ebd9692cbfcda11930d6b8cd066bfb05ee41",
         intel: "ef00bbe9126f86093f19572ed37cebb4ff28bce69844aa6a9982df7598d97526"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
