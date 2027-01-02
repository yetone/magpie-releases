cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8278"
  sha256 arm:   "a41e46d6d6a5cac68e32956f47dedbf6bd85d215c168ce301fbe8e88e562f473",
         intel: "be10fb8e256b04eb6e11b7bbd375f0d822edfa9766b357ec48e5c4e45dd8ed92"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
