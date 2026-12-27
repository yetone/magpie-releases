cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7833"
  sha256 arm:   "8ff59b78987fc392746b693b8796992dedca28d8b68a2dba96466c7c23355f28",
         intel: "e871645d62b60a765390a02435d40b9847376e7f5961622d80d93e64994d27f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
