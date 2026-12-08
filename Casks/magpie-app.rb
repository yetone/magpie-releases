cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5943"
  sha256 arm:   "47be2e69776d0eeedee8991ada6d53454aa1e65e46eb2c0b817b479d967618ab",
         intel: "95902418f7d44413dfd76d35f5e91a8f3024fc821df9a57488087ac7e5e7f725"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
