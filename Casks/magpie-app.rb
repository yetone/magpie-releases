cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6106"
  sha256 arm:   "1431572e35f8ce91f695957fcbf59cf60928772babfd2d3c91ba911fa15103d5",
         intel: "9c607be1df672cd585b198f7ff138e93c44300d106cfc704b7030b2528777292"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
