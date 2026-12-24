cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7451"
  sha256 arm:   "2cb6bc73be499ae2e0b75c3c4d37ada92f67f00d5176d86233451d039cbc4fde",
         intel: "095a0fe7489e29fd495e5dbded0f7b8c8a3c94e123f4e34a5db33a6f03da1639"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
