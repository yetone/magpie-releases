cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7472"
  sha256 arm:   "46465016d7f91fd3784f23c24609ff196092217bb7e2efc670fd9e2014ff19ab",
         intel: "22fa726e6a5ac98df87fa75a380e265aa65933bef0a8bd127bd08b9f51169a17"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
