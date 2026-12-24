cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7531"
  sha256 arm:   "f5f68ff99591f688b624fda739192dbbc968ef37313d3c6d54981de232a2ce0d",
         intel: "27c45f594cbda7f840b667f0700af7ac17186c7788e2ba2b169d7d8f56adcea3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
