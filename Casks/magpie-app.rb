cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7455"
  sha256 arm:   "2ddb6a65830d1f563760edf51f6bca51c70a9d6c221980b2a54e52bc4a659aab",
         intel: "23f0ad69c7a4c3cd5b30ba218c32dff138a987a7b8b5c175f16dafcaf07ffc05"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
