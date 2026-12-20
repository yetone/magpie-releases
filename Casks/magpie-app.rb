cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6969"
  sha256 arm:   "807040cb1506a2802ec672294195c3d0dfd4a8807a4fac30e6d25613a73e55b5",
         intel: "7b1712eddef95095701267f731fa7e89da27896b4a9b94ba9bcb9e2a20e730c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
