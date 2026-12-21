cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7011"
  sha256 arm:   "664096d4584c8019081dff29988b2185ff77d419290bbf0dde8a6e0589ef6ac0",
         intel: "85110a0510d2b8eb0d9627df128a4630965eb7a5fa4e6722c09593bd352b10ef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
