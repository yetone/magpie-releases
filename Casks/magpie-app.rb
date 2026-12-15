cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6524"
  sha256 arm:   "c82cc91292db72982a9dfe9acc12019be7d5c08dd7e4ee7b32f12e5910542bbe",
         intel: "2c84b769a1078fb7428b12fdc60a6c86532c9f18f692e1276ca12af4920976f1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
