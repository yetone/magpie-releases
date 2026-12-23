cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7260"
  sha256 arm:   "7e537f57761743ee29b364fd4c422bd04a11b630ec7195be0d8ce66d250a37a5",
         intel: "9917ae4e8066e93bc47ce2c814c2b44effb04159e380949bc1c423410e397598"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
