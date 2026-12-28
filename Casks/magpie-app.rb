cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7910"
  sha256 arm:   "54064ad87593e48b60fa7b1da3faa37f794545e8c67bbab5905f7f58a0912032",
         intel: "95ca5c73ef881ea1ece6655d5a8e76febf83a70d88c399b8797620c02b5fa331"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
