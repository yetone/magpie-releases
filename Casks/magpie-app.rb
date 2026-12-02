cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5348"
  sha256 arm:   "b30933966dfdd3c2c85b31b9f31b6a8d36bd95799b0fd1d8e3cb25ec0c64d0b9",
         intel: "4bc692413c51e7d85eb9214ef50bf5c37e4d4bcca609812c6f78b5f7ba336394"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
