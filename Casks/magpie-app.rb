cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7959"
  sha256 arm:   "c12588764172d6b118a86205107dd6ac43858b48bd7512d6c6f069152dafa408",
         intel: "ca483a03edb0b7f39bfc86382cbdac5a35c118f9ebe4fde35e5e13bd8c08a772"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
