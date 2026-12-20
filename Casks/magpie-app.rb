cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6916"
  sha256 arm:   "2f544d88162d2749f5a8a8b36f7613993509262e9def2c6c285fa843593bdc5b",
         intel: "234d9634804a8040d6fa4f4fd96abd109a9d97036182d298bd5d7af35c3c8b7d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
