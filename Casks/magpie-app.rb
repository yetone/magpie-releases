cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5746"
  sha256 arm:   "22cd422b097e00469cd9b1458beb19900906d776c0dad7cd43d55f5ab2854c2e",
         intel: "05466d7825bdc3e5d7f69c295b204fbf5245ad53ecd6bd8cacc49b4c00ff9ee5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
