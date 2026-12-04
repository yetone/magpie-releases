cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5616"
  sha256 arm:   "272b667aaecc276514e884fe2c7b55722f991b809a9f88c4a4364a0ea4264ac5",
         intel: "647ad35c94b5723a876bf24aac2dbc759282256944566a061c2b697b6dee6ccf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
