cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5913"
  sha256 arm:   "0e38de010502c74540d69404278ead1156365f469a91b0ed4708d03805be96db",
         intel: "a73960a8b187747f3a7094c809ff84ff914caefb1e4a0f5d505a830043702782"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
