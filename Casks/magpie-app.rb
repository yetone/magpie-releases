cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6109"
  sha256 arm:   "c6ee7c4f83bc5e348f08cebc16bd13220c8f5f3a70ea5b95a897ba6e8ab28ff6",
         intel: "eeb1088b67adf289f008d0c12874c553803561bb19dff68622d8967eaf3149e2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
