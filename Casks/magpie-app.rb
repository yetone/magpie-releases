cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8110"
  sha256 arm:   "9c99d4191676c53fab53b600a261403b67605de8027a2b735f91fee677d9ada0",
         intel: "ceec9eec1561830e249921d87cc92141f5dd9d1f4ece478ca6fc956d09496914"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
