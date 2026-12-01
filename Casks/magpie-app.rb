cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5293"
  sha256 arm:   "ebdb701fd354e07de57f33bf532682a5d8792bbcf73b3a9f4735352f04560d90",
         intel: "19dde4d5fc39cb993297f87f6b3706ec53162d9a89673fa3ea6da443704f61a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
