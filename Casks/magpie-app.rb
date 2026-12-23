cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7193"
  sha256 arm:   "0f43addcfe58251b56a844a0bfba30b0fee4bf9ae9cd2b161de7cdce28e1d40c",
         intel: "991a2af8bec2c6fd819a79f83831bac7ebe07241de2dac193da0c5f6b08806b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
