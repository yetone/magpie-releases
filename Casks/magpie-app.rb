cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7123"
  sha256 arm:   "e9b51060b99c9d85bc1f4afe6d1056f720d5a83c7135674f61b7bb12b1d73c40",
         intel: "d2b4a6d066b2d4a8debf77605c93bf2789915ab4fd62da6844779a438ae0ed80"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
