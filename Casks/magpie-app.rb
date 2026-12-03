cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5478"
  sha256 arm:   "72cf07ca237bbfad962e40128854695b2227860f50c60cfb94913e41d753abee",
         intel: "0dd8c3477423e5ba05bfd50aeeea996a8f06cec40b5de2ba883bb6fd9bb889fb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
