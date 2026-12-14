cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6435"
  sha256 arm:   "5eb1352034ad912545564865b176737f6cf21c814b537dacd58f9a43975175a9",
         intel: "9bb8d29e58671b53f9760528b3889253ecc600d5eec407880027fa84473c0f05"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
