cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7346"
  sha256 arm:   "851c5516b4003a91780f5fedd4f49ebfae98521996de45436df1e33aa5f41181",
         intel: "b2c2fc91c22e4a81ab930749eddee2281776e460effda3910b27e21b387185e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
