cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7562"
  sha256 arm:   "44ed31472ba4f558faf39d03fb3583b91f38f154a76e539f4660c03a1b074736",
         intel: "ed1da6ce4994a6bbca247921a250133d6a029269006378157988c0b7293472c0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
