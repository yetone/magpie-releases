cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7998"
  sha256 arm:   "7d45db2def25812bcc96b143349609522cfa1c8a3bcee1596cc704eaea05850d",
         intel: "1a1e592fa630f87dceaf8c770c2c611ae3dedbd7a04a46523cf57c19f2f2a420"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
