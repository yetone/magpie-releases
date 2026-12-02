cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5385"
  sha256 arm:   "e7c296857373b9a4d2e4f4e814a87afadb741af9c9f27f4da314728164e3c658",
         intel: "f5c2fe28bcb74066e00f127be5af8c0d2f08ccfb3bdecc60906c6ca43f910481"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
