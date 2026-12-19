cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6731"
  sha256 arm:   "47b643a8f1adeb2d312ee1b9c8ef5812393a9ab6dd02b5e517734015775c2eaf",
         intel: "a635a7f1a0889e281ff9dd2cd2cfce7664dbf47753a88f7b63e2b2c1451c6771"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
