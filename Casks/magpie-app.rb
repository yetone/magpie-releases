cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7337"
  sha256 arm:   "96669cba204583b8bf864ca8cec0cf65a445fc49f889cccd50a6a9b72ef4adb1",
         intel: "b256bca97976a42fe1f56ce1a8bba3701c7cc03db4de82e8d0a4da9934ef1239"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
