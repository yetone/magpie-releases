cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6282"
  sha256 arm:   "a4f9654ae841e54c62e080dea135d788b0a25a805cf1c80487e233aee857f9a2",
         intel: "7685c694f36f6a210464de2dde4f4688365995d8527565901e4607523ea77e31"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
