cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5476"
  sha256 arm:   "fe984828f3d1462fa768f68288e10b23c5bd9a6e716ac9b3f02b4d7c49ed604c",
         intel: "b7ddabd255163c921c2fd635b89db25d6d34d84a12a577601d94dd8442988f3a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
