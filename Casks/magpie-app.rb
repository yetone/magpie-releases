cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7939"
  sha256 arm:   "3ac6a3d499ac0615ddcec4ddf95c8197a547a00a525fcadcd9c12a6b828e33cb",
         intel: "362eb7d9c8ffd16e2fddaac0ee69d6378b25a86f8a7fb9ce57ae0b7d69c4cd7c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
