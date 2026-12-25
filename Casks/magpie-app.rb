cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7630"
  sha256 arm:   "b5f5a9e509c4097bd3100df06ce4983f7403737e935a24584f3c94e1d2ed8596",
         intel: "9f749c992b1fd43339d811a6b554340b55d266a3b82ad1eb2e127ee308cd9d80"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
