cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7477"
  sha256 arm:   "f3a7f45cd9e66241e9c625354f35bb7db92c1966a4489de08c0d864d59c079b0",
         intel: "9b49a93d1aaf6786c860823dcb6c16078fb2f93c6fafaf64b4fa052f391bd0e0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
