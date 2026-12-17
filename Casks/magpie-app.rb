cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6651"
  sha256 arm:   "8778723f22c973053e5b30c4a0ee96df6902cf194dfd863b0a709ac88365630d",
         intel: "a10ad605b13eb19e5e1e50f6786bfbe2be40cce22a0bcace3074f67ec35a9c14"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
