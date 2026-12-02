cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5332"
  sha256 arm:   "b7b7866383e102b4120373d1dbcab7bdea8da14f6a33ee07337b4abb69418a17",
         intel: "08edf62f2c0f75dc7692c9fabea4203020933d64f23ba28d649ae809059dc164"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
