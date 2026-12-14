cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6480"
  sha256 arm:   "e9aa6ede8e76e45c946d1f280888cb803b9732dccee47c99190b659ffbb9f871",
         intel: "0af8436dd81520866b3cdca93f6685c9ae9d7063f9777f863f1cfac592cbd322"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
