cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5793"
  sha256 arm:   "a60884f6d8e27f8f263511b1fea343531f3ac8dc04479e9f69f7609027d6d351",
         intel: "b344bbc4de44982573c10364f0d2094640a2d0c7d978635d8720038f61760d40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
