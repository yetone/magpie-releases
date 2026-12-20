cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6921"
  sha256 arm:   "37c63bd0f6c0d46fd2d8ae0328a2060d8273ca6a78ad39a4afe74cdaf5d4588c",
         intel: "f00ec64cc5bad789bf1759b53db10cbf4fcce4fc6fcc5492d1b52fa564d20a99"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
