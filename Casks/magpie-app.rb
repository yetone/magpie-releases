cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7566"
  sha256 arm:   "5006c6ee228f23e408e85d98b630b18a53c8175149375f854e4abe653740eeda",
         intel: "3ab131a08d3cb2b99c1728206e75f7f66fb8de5d45b567233a7e991af402846e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
