cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5111"
  sha256 arm:   "427e1104ade41e37aeee238958b4f91b960dec03c32f573423662f23d56e0557",
         intel: "8802523de34dd20d9a7db650060858109f3d3abad3980a419d5373fd3b21e54e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
