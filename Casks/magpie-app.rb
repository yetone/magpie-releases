cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5419"
  sha256 arm:   "96cf6bd4c5fe78251f4d75ea73772305e3426519c3ae8748c99a2014c429c3f7",
         intel: "988846cbc67c6cd5a6d87520044d72037397a962de1f84dbda5889cf36692f86"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
