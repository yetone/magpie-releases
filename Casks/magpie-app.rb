cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5568"
  sha256 arm:   "d5167d04b18734049432583ae61acc14a905e9457e3377d4f3ebd19ca45efe6a",
         intel: "8af334f7799b9fe1a9dd8046a4329e344be05db9fce47858cb942a33ce1ec5bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
