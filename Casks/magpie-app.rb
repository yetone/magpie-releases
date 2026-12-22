cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7101"
  sha256 arm:   "3e2bb8c8e37b0e79728da366bb4604dbc7ab35147b7842b6a9ff0510f2c44392",
         intel: "b147c9008f92f94f27c59f000a2e8f99a0594935017f8419a06e12112f6a3f9c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
