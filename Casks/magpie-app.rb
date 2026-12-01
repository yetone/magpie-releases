cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5279"
  sha256 arm:   "9b95d2eff08b6ebd840b6fa71522705fc2598a00310185c220b0ad4b77ea9319",
         intel: "bd0ecf5197cd6611e03b24247a51e5be4a08e1b52acd99cc71cebe1da10fd792"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
