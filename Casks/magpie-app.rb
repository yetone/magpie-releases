cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8171"
  sha256 arm:   "e21273fe2da171a15440818b621de635211b22669b3e14b889d6c9c81d2f1279",
         intel: "2d9290bcc513853f1324412607c367516bd00f6d8f26434e321bfd87c2a9d32f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
