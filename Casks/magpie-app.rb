cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8264"
  sha256 arm:   "9d3c95761493579f2dd666a42158f36f437f9052a9f032f711183b6e1d656ef6",
         intel: "01b228785b0e9b808adef384a798ec049865afa59689186f333c5714980a601d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
