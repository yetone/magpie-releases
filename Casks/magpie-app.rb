cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6394"
  sha256 arm:   "5e71a81a64cf5b3d4eb7088346fbdb9d8f4d283769c1991372e90730a626b91c",
         intel: "335b266a160a6883cc97da8d1b322741d5917afc9e47ef028230fe5bd862ec0a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
