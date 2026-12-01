cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5253"
  sha256 arm:   "b49207cd7d82c91c49b3b34aff6289ee3b9bff4a7eb7cc6aa55883b408e1c14f",
         intel: "95c88bb74468e9c19e21b1f935404576bfd116a173226e165defa3517d140066"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
