cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7617"
  sha256 arm:   "af9f8be923d03169919a90db2ef5978f5e69935a85602c1d8b3ecf7bed67b437",
         intel: "eb4fb8b2c229fe7f4240a1e953ec6ac5942e7b096bc34ae135bbefc7a46c4b02"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
