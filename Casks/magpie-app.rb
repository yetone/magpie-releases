cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5187"
  sha256 arm:   "a98ee21f6f40ff17bc60ba5e3f628b73f308f5f43142cca3d7e6d20d7317cfc4",
         intel: "b71d980f5646ff057a76b6e2563fad591163059769556463d79d1341480c37c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
