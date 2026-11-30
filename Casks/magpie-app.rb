cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5194"
  sha256 arm:   "7c25ee26af198ba4591e15d7eab02557a46996d3f3f0cd61d063c0ae395c8a53",
         intel: "bf5bb77cd3a438e933ed87c1ae8fff05d8fda16ecb9d1a7fd6025d4e4713b92d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
