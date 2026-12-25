cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7701"
  sha256 arm:   "fc1ada8cefe88f7cd799c377563f3a12127bf07896aad7274c27b0e66e711832",
         intel: "3c324eff4a98a62d8b6dec4a313bd95022e893ee020b23425ee20ddee037b44e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
