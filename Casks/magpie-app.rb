cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8100"
  sha256 arm:   "3c2c1dc1f19ad29f334a7171ad7c2bed2b9361989e602c25a389f91669e8151d",
         intel: "2b15c7fda86ceabb325f52ea461ec9e47cb55b2185bc04d664fae080a57e0522"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
