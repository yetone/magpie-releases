cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7149"
  sha256 arm:   "e5136bca58b52f00cb049272ea5a3f82c5a5c79eab27078dde4d5c8e06e97ce9",
         intel: "6a186df977ff588db86a540c7084a31772daa7008a09af74e6fe0fd080ae6c8e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
