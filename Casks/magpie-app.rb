cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7364"
  sha256 arm:   "14d7d5700195042bd4e687f26bad5fd359db01fb32050751bed9b507d012166c",
         intel: "1972ac9d4b3a119f6b1e9af5626c4db7f0b0fe6a39b98ed34446d613fc8da596"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
