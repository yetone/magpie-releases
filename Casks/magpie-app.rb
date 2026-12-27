cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7875"
  sha256 arm:   "49c4cbf421505d26088e8167e26002c23db2e38a994cc18f260bf65a8a5cad57",
         intel: "c86c0158dce37aa0c5d14d96c0741be898ea520477655a9ddb8a07f62874a2c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
