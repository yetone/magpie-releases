cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6519"
  sha256 arm:   "4a6c944ee4ad6751ecb17910ad4a63897afd1104153fc761b05079f47cd7a8d1",
         intel: "b840a55f550c8340e161605893902a35c44adb02ce2081a1c4e8c903ec21d43d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
