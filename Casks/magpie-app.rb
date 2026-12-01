cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5275"
  sha256 arm:   "a8e137be8c18a81bad64dc95a6523b589472f78ba43d6ae16689f4c0f3fd3ad5",
         intel: "a05e6bd56f5bb0f1a0e0edd2cc145bc3da8ad8309f120f5a96bdd76ba89649ad"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
