cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6517"
  sha256 arm:   "30d0906a550bc4b19614e86db8d436b2e016f70c7a83ac1c5bf9f0e53140f040",
         intel: "20f39252c5635e1d27818220b8e2f1cd5e16ceb015b87c313c4fa6b814a11fda"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
