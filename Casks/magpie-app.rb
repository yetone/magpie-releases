cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5904"
  sha256 arm:   "2c12c82c751b49e0e28f7267649d21a17d0ce6ce1c0358c5421774164c2f3d2f",
         intel: "0d3a9262c3dc6e4bfb8de782ef8d76c391bca803d8fefa1f88b00349f99a2c14"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
