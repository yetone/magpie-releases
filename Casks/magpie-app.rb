cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6047"
  sha256 arm:   "9fa369ec75f68be8d016031819e56a7d3bd6f696801736a97a2d3e45054b1ce8",
         intel: "4212b29b8d6a282310a60a247cd3ac82ab03e2d981a4a7eac59986f8a9708960"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
