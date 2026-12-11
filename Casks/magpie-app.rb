cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6228"
  sha256 arm:   "84d8a4398d2c92d78120874d2e8588f5410aa74bce96d51e9d0ae708ba43cd06",
         intel: "fc5099ac7c57dd9e21f3f1de16177bd6f5b964ca6143a07915f8fc41915c20ed"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
