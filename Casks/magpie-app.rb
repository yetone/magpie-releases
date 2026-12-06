cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5798"
  sha256 arm:   "d6ed258a458d2d2d72d40a03d7357092a5b6d74f6af497903ba47dbb452e070e",
         intel: "0418f07553ff056c073e37fac01e83cea3a15fa3188614ed26da0029d1b8e6ac"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
