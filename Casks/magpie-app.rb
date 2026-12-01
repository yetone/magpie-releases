cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5314"
  sha256 arm:   "cc8cd80a23121cb517d1ddd1fb3ad675d1d541f9f09e9ee8e3c7e6ab3fe72d68",
         intel: "c144d2c7273b386f5548244f56861c5d25bcad02af229ac90beb40543a6d2514"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
