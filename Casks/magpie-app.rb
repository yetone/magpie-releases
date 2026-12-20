cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6963"
  sha256 arm:   "8bd09914d3de3a6fa04720198f660d56053aaf36607282b6d957ff2f0159fbe7",
         intel: "872ab0095c4b7f8e9f591a61c708ed30dc7ed86e15c86092651720976a26aef1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
