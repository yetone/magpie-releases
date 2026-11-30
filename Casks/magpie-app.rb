cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5186"
  sha256 arm:   "35903c418f5c104a4de6ce38360e0e7f92b491c9b51065ec5ebdc215011c1ea0",
         intel: "d811dc42262dc816d3522e91cfd446265b869d7156ebe7bf7fa004c423430cfb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
