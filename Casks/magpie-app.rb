cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5894"
  sha256 arm:   "c2992e324cf3a6d47e61928a106483a6049d8dcd6d3297ca44f22daf15e70473",
         intel: "b68552995477812067b5460aa7a64f64436783f8cd4b5ad2a66a46dc52d3e914"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
