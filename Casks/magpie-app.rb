cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6062"
  sha256 arm:   "37acbfbdaa08bb533a47ac7a410eeec0ab14f7cb1a8d52bae26d2d46c7e576c0",
         intel: "d3fdb1e041396c2acd83059587b5dac55d94f3a5c754f3ce54d9429691cb2961"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
