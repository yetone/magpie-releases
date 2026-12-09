cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6054"
  sha256 arm:   "81b6a31209df97b14057a4dc012708cd88bfc3e73a812e914716614c194eaf30",
         intel: "10fd516cc4b3d0e24a4cd7a6d8d6e8d0e282922419de90cb41ece0ea06ae13d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
