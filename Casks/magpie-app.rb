cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7520"
  sha256 arm:   "c2ab01099ee269740635429adbc7d0343d2b7cbb04305f9fb44baaa8847f5e53",
         intel: "0f89b9706be51213dcb0510fe95a5342031fb719e710bcc63f058f12e133f166"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
