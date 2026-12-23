cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7281"
  sha256 arm:   "e56add52d1dce4ce4e7edc37af1776f4fb9695afa85e219fded4bc3b4e4269ef",
         intel: "c74dc0ffa7226a754d1143bcbc58ef2838e008f1820e0de6d4e2c3e0a93591be"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
