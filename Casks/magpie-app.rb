cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7304"
  sha256 arm:   "a397e26153ec44768434099be2015b9345cafb944429e515a172b618f1456177",
         intel: "ef9467dc81b4d9a6a58a7b60732965f5ba31c0ad146f9ed86028b3bfe7a82d15"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
