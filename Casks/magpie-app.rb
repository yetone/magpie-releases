cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7951"
  sha256 arm:   "3f820311ba729ecbf9f911566a8e9723e8dcc2b7292ac52ae608120e1e71f31e",
         intel: "4111995dede57cafbff1365fb0f05663ee9faa88a1742f00e74bde16dd795bb3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
