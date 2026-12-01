cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5264"
  sha256 arm:   "35cb53f72f11b303770fdaa84ca154c3d41aee7d8ae81d96b858ee399ba0fcfd",
         intel: "1e65792d7b89602710aff2bbf94b8610c8573196a8dfe844cb37c28d2be3ecdb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
