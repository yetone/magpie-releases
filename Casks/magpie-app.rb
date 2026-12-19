cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6799"
  sha256 arm:   "b9c4f4daa9318c649ead4e8f4d66947e855599754f362063ca765243c3b8f20b",
         intel: "dfd16dd45c33ca7995d8d00cc6a45498212a689dad6d5f4ab290b164f455104b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
