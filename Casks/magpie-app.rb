cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6628"
  sha256 arm:   "8be454e5b2b2d5edff9cc0fdc5d572187bb698fd2a84f1b9a5db849d98b6ed4f",
         intel: "a9ec1089a4da14d5524374fd1ed0a00fd8244c4fd49f88572198370b1c06a362"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
