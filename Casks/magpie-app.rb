cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8167"
  sha256 arm:   "35c1780f8572998c19deda3e509d7a2f92519df1384a141a31edee5d860c4d88",
         intel: "d8a6cf4e21fb60941b1ae0f984628236134cde6cb1af5b59b57b509bad443119"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
