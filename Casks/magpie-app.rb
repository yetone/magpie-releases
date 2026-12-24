cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7460"
  sha256 arm:   "05477573a4ab6875401a2afa80d7322324f630b9c737559c935e5e9dddab0cf7",
         intel: "911923fba3823036461f91ff9a0cdd8a25425b6fc952357072e1c7955b260316"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
