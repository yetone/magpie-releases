cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6295"
  sha256 arm:   "7d4ba7834d8e44e8d71d37327d6827562cf90eadff5af0aeaeacd48bc77d0d14",
         intel: "16d2e9de7e26b78e83f290a4c8aa961ce6ffce7c155ab4b3b9117054e64abc9b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
