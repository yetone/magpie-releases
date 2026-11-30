cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5222"
  sha256 arm:   "9ca51f86edc66b9268388f15e4075fb4de3bf4b09cee82dadd055766e71adb6d",
         intel: "43616817b9adae85caf7b8c5d80d8eb26a0bb8ca26bbac0fe5bd633989412cc9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
