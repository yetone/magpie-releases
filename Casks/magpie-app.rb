cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7354"
  sha256 arm:   "2f433d44412e4508b34ac8185921dce6c72559c61e69b7f087e25e29307cd9a6",
         intel: "911585a9525dead0c2604347859c76d18608a40346c77aa90abf800a8ff9a079"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
