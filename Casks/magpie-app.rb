cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7952"
  sha256 arm:   "f7c0e8d85cb564863b4c6dd270b8cd2aef80326113eea86d8d7ed5de513285c8",
         intel: "9dc87cd3f8dc1eb9994fca4c9cfec571e2f2559befd01af79804578b91f6cfcd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
