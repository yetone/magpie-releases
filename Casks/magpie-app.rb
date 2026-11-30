cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5172"
  sha256 arm:   "918dd9af732bd789ecabf240f779224503250134e39b4869b364ff14c0b4c598",
         intel: "282761384702199c2e030cdcbfcab1edad1fd432648d6591573331d5b273574f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
