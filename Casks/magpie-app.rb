cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5778"
  sha256 arm:   "b8939d1b106c196e5968a891dfb256a2c1c2932d7a83ae5ccba4c99c24c2d7e0",
         intel: "062cd8695ba831f33f97f269d946fd334ed9d35bbd9c06dab847bd44e26097e9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
