cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6460"
  sha256 arm:   "8b5982fd631fed844b96f6070b044e54e7f2c018abf8e3cc3009eb8a6b131637",
         intel: "170ccd9f51bda866bc57551ef96c7bc5d557dab233c69764ac0962f75abc67d4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
