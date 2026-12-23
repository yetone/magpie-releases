cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7249"
  sha256 arm:   "7fb0da08c9cab130ff7aef2c440b93e875e6ea6d820d207941ede575df795640",
         intel: "4351771a3ce35b5a1b834cdba62355096ab8d22a6179f53e61c265a6b17397ea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
