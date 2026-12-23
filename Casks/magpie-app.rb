cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7201"
  sha256 arm:   "0c55b37c535c81c6f84719b454ea7424010d40cffd1e496f21cce4884f319c12",
         intel: "83cf043e4680fadb7a30641ad145d826a86d6f076d26346835ea2fcd3cbfd815"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
