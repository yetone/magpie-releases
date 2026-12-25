cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7670"
  sha256 arm:   "d24c6eb298c6f2b0e7ff60f7fa2ba6e5e4cb556afa7995916155562ddc214ab0",
         intel: "d233386593e712311bdd99a86dcb027ddd9a0c8def8b2a0d8141301af8700052"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
