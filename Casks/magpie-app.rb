cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8210"
  sha256 arm:   "0706f2ee1f2b0e72c880c31d2f7c84887232d5394a3e44416ada5bb7125d8a9e",
         intel: "58b9d98440225c05f02d266178b55f0863b2f12fe66f77c55ae5fa4c82703741"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
