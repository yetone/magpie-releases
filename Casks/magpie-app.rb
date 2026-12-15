cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6515"
  sha256 arm:   "b52be3fff9eeb521610f5cc6a3dc8bf0ec3fca3bac61b9251140fb6b47a8c44c",
         intel: "7816b60655595d0f82f453eee982d41d13571531f0aed45566206bca43f77550"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
