cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6526"
  sha256 arm:   "d196b1f5cda8beea017ac8bcebf05afb6d047b29fa5121531ae503f184bfa2da",
         intel: "9b5cd690ec853420d285270553060c392c1d25b72d071513dd7349b407ee51f9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
