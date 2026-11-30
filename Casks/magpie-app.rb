cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5155"
  sha256 arm:   "4e5f55aaf102226a885671a3aa165a63c6ca8bf5090476cecf10c7ac3e3dca94",
         intel: "9c99a6c80a6139f13d84ca26b1c027fbf921f0f7be3003ba4a240db2060025db"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
