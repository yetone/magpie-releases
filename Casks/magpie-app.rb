cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6082"
  sha256 arm:   "9bb27b4b881174873b674941316045cc42fd055f6177c522fc1539cd49b5b147",
         intel: "1a34cf9d5d789fcd32e45bdf59346e69ccad3d7dfe276adc0cab9c1e8f1f4567"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
