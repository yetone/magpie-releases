cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5627"
  sha256 arm:   "3376cca40c719c8bb9b662e0a6252c7d4b4f2a82656614ea796b056dc7b96795",
         intel: "20c6c2348c537825ee456c0818bb71ce15746be2c2983c57bc57eb8b6598ead4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
