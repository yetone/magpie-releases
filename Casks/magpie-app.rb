cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5674"
  sha256 arm:   "9c1a5d0fa72f1726691d14f33f30e621a530f303034b8a1005b24d858e58d022",
         intel: "b1a8597b97c9245f916e0743b0083d5eb8ddd0b0abef6f32a3d6ad3274770f8a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
