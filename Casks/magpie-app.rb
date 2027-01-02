cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8253"
  sha256 arm:   "7df25bda5661efefe97321db396a74a9feea85a78ed71207b8e54a2855171a4c",
         intel: "c9f5d193cae67ddd503cfde95c4563390f6174abafba5c7f104fb98660b7cbf0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
