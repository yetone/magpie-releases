cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6335"
  sha256 arm:   "11cb93678e65759d385034ebe51e80b06adb4b70609570811ac696017f53d95a",
         intel: "410cf02c10938842841c46ed2615792491c1f72f8654624279320988931af2ee"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
