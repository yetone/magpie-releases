cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7659"
  sha256 arm:   "65e5be6ae18c455393d823673d70c0c4c748b6cecae4e1f0b3d87890bf8a7cdc",
         intel: "953621b42c82e5fe61b933c7279ca1fc09737733628702c2792cfc18a3ebf8b1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
