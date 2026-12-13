cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6381"
  sha256 arm:   "3875aafadd2a0943e50c26519d5d449d99af34cb35a292aea9b2792a77a2d63d",
         intel: "5e674ad9d93724e7612b40adabd9aee7ab8025aa21055c23ca931a68204375db"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
