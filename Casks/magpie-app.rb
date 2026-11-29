cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5114"
  sha256 arm:   "4fa0183acd88c4c0d034221d338b5bc0d2d1df228d254f13771a23feab8a9cc4",
         intel: "b8bf9936b2c42a86e22a18e6dd847defb7749c7b862fcf013933cc3424549857"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
