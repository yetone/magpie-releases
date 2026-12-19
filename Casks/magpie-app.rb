cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6755"
  sha256 arm:   "3d27cf8bf3846ba502168420e65afafb9f006ed72963153e4f0654a3caacd3be",
         intel: "2afd973c8a61eaf86ee80446949407fdce8deca67c4e4490193b7eb4a4ee5f36"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
