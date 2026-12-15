cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6561"
  sha256 arm:   "df41d6003f117e75d93c00ce0a9b2559e08a3f7e6c7aeb30314488ca65db683d",
         intel: "c7c591bf8a5a4537f5d1e77c5f0160443b2d6910259d83ac949d6919783a36a6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
