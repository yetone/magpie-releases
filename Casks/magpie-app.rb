cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6327"
  sha256 arm:   "241d687cd04cdf1eb842c3f1ca5f772cb4949f2c4bfd908faaf819089252430c",
         intel: "65d833f49f940a302194c1688046bb545033e933c2c04c090ca3d5ccfcfc57d3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
