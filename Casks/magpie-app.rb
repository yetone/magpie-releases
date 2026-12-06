cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5807"
  sha256 arm:   "2f4b56cc167f605555558f639735d0779b75954612d1614b0bff0dcc54664a87",
         intel: "bcd43e7cd990328af07f583796a05714c9bc1a4ad794fd34388b7dee65ddbf52"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
