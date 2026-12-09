cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6049"
  sha256 arm:   "64a8ca004cd2a4221b61acbbb11743d67af3e0263f8e62f911996629720c76ad",
         intel: "3ca30c491e4156380aa36293a8f67c4394db8408ac18c5b8723fb272d10c6085"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
