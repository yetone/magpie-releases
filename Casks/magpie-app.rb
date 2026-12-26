cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7787"
  sha256 arm:   "8a123c13857a9d4c6cbb1bc8fc545b7ffd6685b8d78dda44c52f2b7bae322338",
         intel: "ff06a8d9c091d1b084e46f855b35ad4b3b3d37129f03f0a1e80354419c9b9560"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
