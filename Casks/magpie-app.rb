cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6139"
  sha256 arm:   "955eae63cca7529661154ca1ed72904352e68aa9a718f54f67d05def1dbe6316",
         intel: "cabb4d5bab12f2bf75c77657e4a01264e69998e2d9e7697317835a0bcfcafd67"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
