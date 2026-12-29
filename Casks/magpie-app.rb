cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7940"
  sha256 arm:   "5e7949327490015a88d38e86e68930b34df83ba7ebb42d36b00347b7622481cd",
         intel: "47390a29f5aef832c01d6ff9ebb11e577a160cd0b194c26fbd5f4c21e40367d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
