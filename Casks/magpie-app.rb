cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5083"
  sha256 arm:   "6eb1fd2c0c44c3c7f082b50b05f10c50001ab701b8a97822e3f565a44f94a812",
         intel: "f7f355c9da54d1bc5d4ae53a38f9f852daeed5768d0e523dd92991788b64d85c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
