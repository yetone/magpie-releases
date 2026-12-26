cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7719"
  sha256 arm:   "c83ee0c71daec72c3a37dd46f2d9ec16ab197c965e7b0577fbfb374dd064cc9f",
         intel: "46856f862f1bb6b6d1786b704f941d2b3852b6773a5aa9e3ed3cdee257b155c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
