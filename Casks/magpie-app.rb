cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5648"
  sha256 arm:   "d1e8d367b68d45222112d4fb6203bec6b89ea721c0f1b33782c692ca11af7b82",
         intel: "a1963f2d1d51e469ff0ea024662fedf1fc8eb47ef2d496433961a350ea800744"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
