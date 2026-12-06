cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5835"
  sha256 arm:   "8838324b5400fd189e3af1fddfe7d8e7851ee22d605b3c9dfa0f802973a0f219",
         intel: "c8e74c81bf2c5feba4fb65000b5bcff2cdc4c5465b4b6fcf3e8c37e32b780709"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
