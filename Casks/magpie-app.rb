cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6806"
  sha256 arm:   "07570325c1653c91211383d2b7fc6185b7f9ed14d8a8c60e318e663a456e6909",
         intel: "d5382441065f174b931d95e55ca7f51d8db0dfe9737568ae8ef10ea40774e740"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
