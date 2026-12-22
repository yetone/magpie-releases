cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7107"
  sha256 arm:   "2c6d4ba53a1ea6c7203f91c8e00a572c2b288465cef459ed368e70d9c50a5696",
         intel: "ef46ca0cb80349e58c43b5762b12c49cf7d5ef456a6baa930df0350eb425a2e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
