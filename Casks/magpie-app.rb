cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6239"
  sha256 arm:   "dedabcd0283078a8ee6f48997a4e5c174f70bd22ec2506702cc181723636c2d2",
         intel: "de7925bf58bf0ed2eea84b6f25a1054f7ce6af28219a1a48691246051f2d0434"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
