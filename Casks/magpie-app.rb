cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5463"
  sha256 arm:   "653c405b3aecc4964913044302838f04b9952d78a020dc8bd166579d502310f9",
         intel: "9554780d79659050de2aa40080d107f1edaff59a94ee2dbcc212bd454852cd7f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
