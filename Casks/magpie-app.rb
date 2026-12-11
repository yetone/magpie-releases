cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6216"
  sha256 arm:   "f42262e1040a65505ecb0f2ef35693342134b116a323898a2880d1768a17a151",
         intel: "ff545fefe665167f88f52d9fb4fc91280ae8fcc8ce43589c842972907d4912a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
