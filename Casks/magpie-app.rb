cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7217"
  sha256 arm:   "d5e9cd63e1c4640f027200176936c6b4f2792c6b87f29e8395cba76440ff521d",
         intel: "eef27174720cb5ea6026621b3919fd8f2f09519a2f2a5d5d83be0cd76e521a4a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
