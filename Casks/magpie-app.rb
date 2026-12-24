cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7513"
  sha256 arm:   "54ceeb4813aa71a6ed86327882ff96820be55b55a1d99812e427b6c08dcc902f",
         intel: "fe3c6f7b8723f393da7b85a36339bc987186cc1d4a88338c96bd6c5fc130a489"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
