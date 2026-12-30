cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8064"
  sha256 arm:   "3f179f3f07f37e07b513423e8940f0dc09e9c84a77ed926d7dbbec66ac4bb2f3",
         intel: "c7b070ba0290c3f646bdf205794bc268d9dea5ef48ce4874e537d50f2bcca4ea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
