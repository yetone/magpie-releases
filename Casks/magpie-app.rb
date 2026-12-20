cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6877"
  sha256 arm:   "7ac84de3dad1b9c75a7536301e13400f18e2916023ad8f500b7ba3938e570f58",
         intel: "f52265bf0207def0266d37b272a9f7c7a70f0db19a8e1cca2bb206ead214493a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
