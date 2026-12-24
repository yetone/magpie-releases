cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7417"
  sha256 arm:   "f0de3d5fbacc1ec708ad985277d407c471af45f4b28b6e92b344a60fb0c82300",
         intel: "cb5efd287fa33157c87a602bbcc3a36e7301e77a40520b1dbb670714d4f74c70"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
