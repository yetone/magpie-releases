cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8045"
  sha256 arm:   "b26c15a8b27e9807f42c4d9b2de6a172bfba8bed2cfb42a2c0f24d58d32f522a",
         intel: "7c6e38d0cb2be66c0b8d0ab0e0aa8015630bce659672327a16085bbf00e1a268"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
