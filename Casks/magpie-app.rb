cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7829"
  sha256 arm:   "5fdb1195c0957baa5d3852e3d5f3ca9d6bc581f5ab8dc2ccf058a8b57661be15",
         intel: "f5cb5fa51e149216631f0b250457392ae2d7dbd7c51d9542af253b535c0910d2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
