cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7075"
  sha256 arm:   "37d0cee2b64dcc2c80d9d03a1d21f6b50f59ad80819474fe358df3a5b53e4327",
         intel: "f15178fb0ddb567e3021061f0affebc9f398876ae5fbdb9f47007488bdb0b2db"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
