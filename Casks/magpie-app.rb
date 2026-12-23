cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7156"
  sha256 arm:   "7a3b9c6274437716892a45edee193161bdaf19adabedbec3c47178fa6d750c4e",
         intel: "39f7c91264ea0889bf844ac732ca8edfb5a8931f24e305727fa28d6bd6139811"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
