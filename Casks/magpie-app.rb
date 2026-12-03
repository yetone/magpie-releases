cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5507"
  sha256 arm:   "e0d2c3fa329c8e87b4b19757f6e0d5a0c3ed6dae8c10284b72844dc320fda4c5",
         intel: "dbc94a32cd8ea6a1b2f7ff9b691c9d855c4ee9d76f0ff5125e8899f20ca37f31"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
