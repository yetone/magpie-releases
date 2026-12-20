cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6981"
  sha256 arm:   "9871541d003e507fd246af1fb620bc45137fb524a79a66821cfe8ec3c9422d37",
         intel: "3e89c28275419facebcc9c1872d1397d7949b0a1011171a8fda2e23f69a9f403"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
