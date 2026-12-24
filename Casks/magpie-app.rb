cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7437"
  sha256 arm:   "d0b11577701a5381b7a7cd0c738b10fc88adb0bcdd1b29babc895b7ec15623e4",
         intel: "d96d7a53f6bca25e6476b153c5703a1f21c56a861ed3b0627b5574af6a4fc087"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
