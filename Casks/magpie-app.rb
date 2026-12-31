cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8146"
  sha256 arm:   "a1ccf05090fdedf9e0aba83b431729020d21ebc9f9f141fec7a5b8dbb762aa2c",
         intel: "dd60a3734fc8475279e20edc5c59c1a50d6416bafca27fdd0200cea1d35cae72"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
