cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6884"
  sha256 arm:   "ea85007d4bc705d22eed672ddafa5eb93a689ff84e547ada560663df654604e1",
         intel: "02cef220f1ba82f591c6ba504efc5f3589e8bc11d9eba089867fd2d647271a11"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
