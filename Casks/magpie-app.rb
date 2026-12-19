cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6788"
  sha256 arm:   "5c2f8383186377e4f4c03aa5b4d728aadf2663be7d8d1ebda971486869611478",
         intel: "8341a94b2712cad59b4fa8e17ccd608810af0a9ffd3b3008212c34fb93f36d69"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
