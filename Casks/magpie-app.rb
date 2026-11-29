cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5109"
  sha256 arm:   "ea35796a5a603fb4bb06e0e79ce3c147578a66ad5812135c7647d4b1cf11d85d",
         intel: "c7cc12b2bf4ddb032ab56178a8b95f9b1fa2e8d76ec86e1a9c608c198127c421"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
