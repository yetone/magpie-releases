cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5556"
  sha256 arm:   "dd56fdf91cf1088cc9c19c73c631e4c12f43f801a35a81a95152fd73375496d7",
         intel: "d2e052d3a4ee7f0aa83c88096fd26d201bcb4b35f1e66ea5e5b7efed72c90c2e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
