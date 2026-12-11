cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6193"
  sha256 arm:   "8e8bd23c937265d39e04a18f58a697a804844d84420ae0d20587eba1dd11d378",
         intel: "4905226ec98ac5fb0615937346c6969c73ac305a2db85d28677b7dbd49f58bd2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
