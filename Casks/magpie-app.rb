cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8179"
  sha256 arm:   "260e6c7fdd6743aea92cadac74cddc1c296321be0bc9a2895cf9be900d0fe279",
         intel: "f604608bcffa695d97fabc86d4bdce7747de6b42b261395ea430a42ff63b0970"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
