cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6742"
  sha256 arm:   "8fc8ffb3693123b0e7e8681d3ef5d6b2b81326d2513dda9e3c9320d844ec82b5",
         intel: "6e692f75f1d03b59eea5297050f407802a7065962a5d79b5736c77d97273c7e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
