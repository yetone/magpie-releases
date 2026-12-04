cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5671"
  sha256 arm:   "50f94e4f1c572fd0db766f4d73e4e74512bf5a7ebd38873f9e893a74ec1eb0fa",
         intel: "837dacc285be6005083fcf1bb25071d14510de1fbb09efedcc47953d23c3b7c6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
