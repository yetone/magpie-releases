cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6909"
  sha256 arm:   "5a666a22153bb8bf4882d7b2797a5a34ea2f186cc938fa36440c5c648e731bec",
         intel: "4c5bf0424f7e5e3b00c2a4dbf71b9f7f038b5d8f136106b6c580d4a67bab5bec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
