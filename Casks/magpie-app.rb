cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6989"
  sha256 arm:   "c017f127199fadeea04bb7ddab247a3a7953425df9c5aa2612fc10e2d4f5da37",
         intel: "09a4b87d52956eaafd95073eea462075687652e8668ec98780c9add17891e079"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
