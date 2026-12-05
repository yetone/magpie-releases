cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5719"
  sha256 arm:   "c388d9b3ff2ff8a359011ffca790129c83ced62485edc9815f208680a2cfea13",
         intel: "322147e505bb54b1ae7c83c8ad41035c1c68d60fb25ed5df5660c2a5040b0031"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
