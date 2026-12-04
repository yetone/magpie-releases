cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5614"
  sha256 arm:   "31d9c1387857f944864dca00857b59c6adae961f9e616423085af989cc3ca767",
         intel: "de299c8fae3e54c9c34bd72b7dfd121cb4e9a7e1e7d56512554a0b4813366d50"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
