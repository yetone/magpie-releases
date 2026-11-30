cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5215"
  sha256 arm:   "be6af483464d9854fdec6005c3d4207f6278f4c08cebf166d4a00525cebacfa7",
         intel: "c7f5072da09e86b37ddeaba8159064bd48775b02ebb758f6f672b334a86a799e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
