cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5270"
  sha256 arm:   "1ac6233bef5ad75f93245bdd296d3f2f1a2234177e69e8a25fd0a0ff99bb793c",
         intel: "5bf2ce07436a50eaa0b4115fb7b94bcb7275f562033b6e7a4f13c1f2eb13e74f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
