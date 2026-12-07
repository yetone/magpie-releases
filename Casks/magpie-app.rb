cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5871"
  sha256 arm:   "9abb3fb6fc67cd928acb61f68f1fc9b6eb9ec776cf08638c68ed4ed6af49770b",
         intel: "0eb7b6b6166062a451793c8bdc3b369d26f16545cf32439c206775e4aaf0c202"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
