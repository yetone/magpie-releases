cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5166"
  sha256 arm:   "37b76a5e589e2956fae51cc7143d3630af2231bb6555bea11c8c179f98a2854e",
         intel: "f7d085ba743141b048d367496b0c5b2f6b861530b2c0af5093c8986dccfdf4f5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
