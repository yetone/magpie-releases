cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5650"
  sha256 arm:   "8aa24db369aa91b10ba0dd9afb09fdbbd1ef0296a30f7f3cf34c9af0ffc92e1d",
         intel: "7984402a7aa4893e3206bbbeba37071321fc17507790be58f68eeae24ebb6ea1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
