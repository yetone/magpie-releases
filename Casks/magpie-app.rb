cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7870"
  sha256 arm:   "36905faec3af65431cbc29a0eb4103b87a6a5123ca94e9390a8ad5e156ef4fb3",
         intel: "4d4ecf832863f097acb64cc5d669185eb155ece813de0f2bba63b509385f45c3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
