cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7981"
  sha256 arm:   "349ba391f35bc389ee7e966e082deaf92656e6a4bc5ade4b537013f2ed1f1081",
         intel: "c4c49d18e1f209f6c9938f922e5fbed0c9fb8943eaaa87b811b7a44dcb5d9eed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
