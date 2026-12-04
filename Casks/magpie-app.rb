cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5651"
  sha256 arm:   "c6bd648319dc3737f287627cd6f741d64cac086f070be84523ba79c24da43c09",
         intel: "7e2aac3646e4a4400ecd5053695db5f35e6c8648918259b0b3b5b5bb14af1f16"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
