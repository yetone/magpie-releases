cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8027"
  sha256 arm:   "4b0baf4fe904167ae89c214302276eaafd24d10ca422dc53fcc31efc0f506c01",
         intel: "205c4f99b76e15a49bf6bad3c634fcecbc66113daad431c1fe47d5d654bd2cff"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
