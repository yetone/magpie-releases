cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7383"
  sha256 arm:   "39d0949c08c80f744d09d2788310c4c53d53f98f48190bf9d436ee52c3d9ed73",
         intel: "8b866e267627eb8eddf6b0f0d0b2e110d35c62e2f4de1b43e74b15cf3c5821f8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
