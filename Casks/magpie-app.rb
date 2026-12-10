cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6070"
  sha256 arm:   "43dd0d2a8c031ae936f046f3d81e9d4d319de799be23924a1fbf33cd742ce6ec",
         intel: "0b2254c4d7282c8d3a4f30269e1456dfeabffb91177b704fbc30379c912c48d1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
