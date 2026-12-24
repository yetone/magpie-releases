cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7524"
  sha256 arm:   "678da1f36a7a75c49085843dfc673d270d142ba036fb42924de78c8392db6371",
         intel: "84402fa6ba6456d41c2ce11e9632a2795ba30edd742e03b023dbae98256392f5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
