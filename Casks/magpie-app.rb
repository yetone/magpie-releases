cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6269"
  sha256 arm:   "cf7f1b01315cc0549f3dfa305b9189ce1103384f6f4b80ea6081626fc8ae8238",
         intel: "5f429d1657a3c3f365bb42c1437e7ac687561d618d9b07828898a3b98262b8cb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
