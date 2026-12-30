cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8062"
  sha256 arm:   "2ab8e0f1755c63294f9317b97f4584937d163b434e86b9be9dd7c429f3d183db",
         intel: "edaebdfb95cf3739ff54d3035e3c0a03a300f39d96fe1814783a21e9ae3a391e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
