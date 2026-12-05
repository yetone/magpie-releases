cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5732"
  sha256 arm:   "c18bd752c8e1809aaaa74f3f809ff7c5ea6b74a422ce5b0f1e2ec1fad291758b",
         intel: "5a8cda4b1481f6a53c185b5e5b9879d08a65d79fcdc3914848e888b2a3577a1a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
