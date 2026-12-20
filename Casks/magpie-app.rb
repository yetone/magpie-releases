cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6912"
  sha256 arm:   "55ee8043e05a2b62083adb857a812c87e22483ca137534bb9a9107806e85c7b3",
         intel: "774542faa01a0a27d7f5d9806d4b6bb450dfb08ee5d52726478f3ca3e7888069"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
