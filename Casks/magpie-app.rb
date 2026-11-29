cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5106"
  sha256 arm:   "c4e408ebb1c3a488c06598fdf3a944058edf2b2d4fea7de0dd3516fff7389a23",
         intel: "cc534ac1a5d8d505e67ff0a429a0944aed0d36a2ca462d392772831268cad90b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
