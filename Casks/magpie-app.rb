cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5401"
  sha256 arm:   "07de7857706351204f82f8e7a534abb736d6f93832919551ffe5ea57f5ee20a0",
         intel: "27112d5c052d86d6fd4c4b71dabcb12ad3eca390b30cc1942ed62e13be2fef08"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
