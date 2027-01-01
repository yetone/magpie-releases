cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8233"
  sha256 arm:   "d0969bf05d709cac067d0ff2be9902bf995d1e67526d7b9cd2fc686409cfc2ff",
         intel: "26357674a87f8c797f28d8f0ca6526d450353ad53ad79004a509d3b0e6d4585b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
