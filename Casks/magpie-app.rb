cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6470"
  sha256 arm:   "b155737c117f4d21483fbd44bd52cea43b4927563f7b42146529eb5b3b4e53f9",
         intel: "a0436409ea38eb2194755fb239444a19de4e3b3dcc824dfc0d1784926182c023"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
