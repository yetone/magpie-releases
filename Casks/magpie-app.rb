cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7474"
  sha256 arm:   "81548af89797e5523f7daa0c9544afe98cfad5e0d649fed0dfabebaab02a32fb",
         intel: "d12f3dc690bf313f275a95befac13f0167789820c2bb9cb9481883c8594a7644"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
