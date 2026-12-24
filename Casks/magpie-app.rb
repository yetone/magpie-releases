cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7408"
  sha256 arm:   "3cab80aa98c0e165fdd7d41d5cbf92683fd1939216e4a90b9a6b214b3fd46184",
         intel: "d029cde9798ea498cd475338d4cbad1beaf08f93965d15baaf48cad10850a175"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
