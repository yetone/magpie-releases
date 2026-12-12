cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6283"
  sha256 arm:   "5148074a85be6bf3b9258c700e153e96a813e32f7e55f16767ff46b8dcc5ef96",
         intel: "0071524dee5349548aca51e584a3bf7315d36f82f95943eef3766b3625c7b505"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
