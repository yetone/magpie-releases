cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7049"
  sha256 arm:   "151773cfca3a541b3911777bbc1c5585237c9dc75d38778ccb3a26e98f6128d1",
         intel: "2603adb0be0b5f2f93d0895a09d9f94b29925c4bb3b0dc4c22712fb71c2f7ac2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
