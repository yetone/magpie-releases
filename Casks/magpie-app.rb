cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5919"
  sha256 arm:   "94c328c9906535c8959fe58fc039f0b19220c6111eb2894c3bbb49aae61f897d",
         intel: "0f10200c1236e8ef297ec5c6c8d6665cd1183ea95df49cbdca3c4390bdd9d4ef"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
