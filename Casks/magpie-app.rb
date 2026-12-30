cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8066"
  sha256 arm:   "562c5afee32e375187b4d32914bded2e050e1e64e5a310156a7ca62577c436fe",
         intel: "2f9ae1d8606e49d7a4d523701465612b6fa25451467174277211995273d5585d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
