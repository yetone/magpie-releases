cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7677"
  sha256 arm:   "88fa079964b9557a78555af53ef5e97b892c7f028cdebe8df8c1eb3bbbc3d764",
         intel: "273ff084103d302ec75175d5deb7f5cf3183b39d2201ccd8b3ed4bd15dde3629"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
