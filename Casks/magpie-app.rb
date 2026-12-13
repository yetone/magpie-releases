cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6409"
  sha256 arm:   "cf20f68f1adcff1703e4a87d12f41c334eac6f3be838eca93ed2dad64bfdb579",
         intel: "c9922afdf683fe1a48c703f974b29bb440a63aed866e60874ecc5eb6c09661bd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
