cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6433"
  sha256 arm:   "f83d8d25294dddfb4be610291fd3656018afcd44ff040f1f7288ca6cfd6eeb2b",
         intel: "e45d19e73e85be48f198989c4f1fe90a0617f89088b6c6a21a8087ec938a7b41"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
