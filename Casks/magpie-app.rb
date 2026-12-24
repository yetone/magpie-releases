cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7361"
  sha256 arm:   "ba9dcc304a521979f00d436beb666a958aa51d112a20765b3d473f5b03e6e094",
         intel: "6b68977e0c627158ce233b74690f3f55f23ea68ca9545e0869ae6a5149c6adb6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
