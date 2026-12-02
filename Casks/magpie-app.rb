cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5369"
  sha256 arm:   "e2846a2abced39cf07832a356b449a920f3c3445971abd088f9a350c951d3074",
         intel: "3eb42a9c73591cb4817a7044feeba1ed623ef47272f0409cfe28ff0cb2feab24"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
