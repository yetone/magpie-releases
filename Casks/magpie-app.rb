cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5722"
  sha256 arm:   "c6b3ef388b6bf019b2b7484815fd2fb60d43fe5fffe27bdd952f998059532050",
         intel: "0a3d84f4ad6e9768d8ce6433cb562e27233ce4561340cfd54f15aa64ea6ac210"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
