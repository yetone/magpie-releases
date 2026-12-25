cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7612"
  sha256 arm:   "36b0e0a79fe09e82ef0acfa4402fe9c3ef794626dc625c435ef414d2c4858fde",
         intel: "77c9e4c49dfbddc9e8df5977c075a2a1fd44f35aafa7ee0743f7c5e2b2c89288"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
