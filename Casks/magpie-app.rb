cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7001"
  sha256 arm:   "ad68d82f0a18f8a4b30e628c2b1699db941996029346ff1f307ade996394a27c",
         intel: "886f517250231dc4757050e1995c62aa002fb2412939bbf8c5da7367dc94d4d4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
