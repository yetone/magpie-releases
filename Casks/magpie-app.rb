cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8012"
  sha256 arm:   "c6e7591e6833e2ae7e658866c2f180ff384b7f8c89f6a9337c6495d98e99c1e2",
         intel: "da4ca36f288f6375cead53cfd67315472785cd293b96d9c5833bcb4789a2115e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
