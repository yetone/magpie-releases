cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7085"
  sha256 arm:   "5231aa608b0aa5fcd81cbc3baeadfa473e499fcdf9adb72aee153834cd41be4d",
         intel: "8d0be73dccfccc65063e0d1ddf121d6662078741c62e65d98c37221fd5b26462"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
