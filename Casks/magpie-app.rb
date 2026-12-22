cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7097"
  sha256 arm:   "5b814e516410ed357ae70efad707f60cdfbc12a53c791927ee8fb6762ee29674",
         intel: "64a02c7a6fe3537868175571d5863e21abe67d7786cadc0a8dea326d8c6332ec"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
