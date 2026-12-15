cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6496"
  sha256 arm:   "886a1b1b8cef7971e8736cd4e8229197c843234f5d3f9649c8cd307ef9a333ee",
         intel: "6d2785765b91d9bd6cfe5767724da6fa0d7b3239ac3e0385d8e4ec7aafaafc89"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
