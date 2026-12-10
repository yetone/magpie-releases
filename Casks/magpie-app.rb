cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6076"
  sha256 arm:   "308592d1bfa82c9bba1754a7c3764299d314e840f61a7aad20e193aa7fef02ca",
         intel: "3dd62dbd8a0a938142e77d32989f5204ba2694cbb831a8ab02b43b87a47d2c0d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
