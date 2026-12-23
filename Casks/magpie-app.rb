cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7297"
  sha256 arm:   "c7223ce22b1a3485e121ca982a9ef5f31b401f1c1527aa7da0a6a32351d3bd20",
         intel: "4484fd86633a86d4cebf33ff4bc69c16602f450f2d0f7858b12a44b1372e6bae"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
