cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8239"
  sha256 arm:   "d35dfb7121377107a57b7771f775e598a09ccf083a4c018a9a5fb77b68cbaa99",
         intel: "ea3d08a8f09e2a3f0018d56b8b124a84617f5ba70ffa2f5787d69e55ee469684"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
