cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6673"
  sha256 arm:   "16341f4f830050c9117b4ddcb44e8b8c4bee42d6dbf798e4b2844849ae49bd53",
         intel: "33aea1004015a375d37bb6d009bcf9dde5b66a175a2ef1bceef19b2fc16213e1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
