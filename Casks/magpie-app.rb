cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5341"
  sha256 arm:   "9edc2bb2bd1572555f791608c9eafa57e92c21c374133976822f8790f427f786",
         intel: "d226912f0442dfacf85e59aeb21dcd6dcb9f5504a012b3e38855ca9adb91c25e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
