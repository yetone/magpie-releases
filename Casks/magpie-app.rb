cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5493"
  sha256 arm:   "eb0d32aa6cd2d955983f049fb847ed48731e8edd7761ca6bdb4ce4633458997d",
         intel: "39a053bf0940440147f0c6bc5d1ee5b679864b89aaa1fef9c6ffa50ad701c899"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
