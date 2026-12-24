cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7370"
  sha256 arm:   "813f986b2275d737354e3cb06771831d1c1fbd6720397650bfa87f1c5e3dec46",
         intel: "cd9a9b3b2851f629be745e0ed955cb35dfa5f079ef07b4eb642d85c5cce1efe1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
