cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6095"
  sha256 arm:   "f459d7d33d8b5921e4b71fa1e394003566e5fea904c4ef83ebc92b71e9eab2d6",
         intel: "97f10dbd16b644c173d04d1f7d3b63cb9a6462a08c7d4b7ce67eefd3da1a77ab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
