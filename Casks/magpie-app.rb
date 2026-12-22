cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7052"
  sha256 arm:   "ede6185b8a6dca681fedd181ede3b5d33df15984c548da1a78bebf11eab3517c",
         intel: "ce581fb6b62913bf701ce6b01b551edc6bdcea25d38c3cb2b724ed40921a0a7a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
