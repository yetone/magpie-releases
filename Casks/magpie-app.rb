cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7925"
  sha256 arm:   "b6ae628787fd4ade26f7b9faaf450f7de6f260083286bbdc34a02a0e61bb54c8",
         intel: "5caf93895b7d49b5a892a64917e1f1f28d45fc7c172fb433cdb40583f5a7de29"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
