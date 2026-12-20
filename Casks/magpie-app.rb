cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6946"
  sha256 arm:   "e442b7a587966d8cc82781a6fc95e5612372779ea7e2c154054b208c4f404963",
         intel: "ba5c0f311e499a9bc8feb076e97dcc5edcf9d47dcaea7ae03f42c3ad5a7e16dd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
