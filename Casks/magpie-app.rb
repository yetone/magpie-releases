cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6658"
  sha256 arm:   "27ba018df31cbafe4b66e00eda4311d931f3750fbedd9e00d22a39f1b7e87fa6",
         intel: "691698e83731afeca09d2cc6793eb839f1fa7011e9f4d8a6de13cf869154e5dc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
