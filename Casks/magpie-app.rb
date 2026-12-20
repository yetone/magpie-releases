cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6930"
  sha256 arm:   "4255aac61cdccd10f9bcf634b071bf192794776840a76d90c7da4afdaea0e71f",
         intel: "3dc27781af25b9d8e9e9254d45b991ba522cd9e62eeb7212b0bb4fd667cfa7f3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
