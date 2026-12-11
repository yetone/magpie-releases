cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6163"
  sha256 arm:   "0421938c543427155bcc7b0d49b27250fccc8f5a5e7be32045e42da0a8cacdc3",
         intel: "21127511a9d79fa77a9043b25d11e58c8edcc5b0a62fae008566e56e4bf7eefa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
