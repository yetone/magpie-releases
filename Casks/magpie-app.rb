cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7679"
  sha256 arm:   "c40f1c4a94232d7f7041cd38fd7da591a477b5a0b3fa670a45980f6fe0e3632c",
         intel: "05714ce5b02c8ed290e354edc180ba18293821c46f23c1cf3b2bf3bdd3e281de"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
