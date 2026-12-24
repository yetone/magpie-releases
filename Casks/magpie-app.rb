cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7512"
  sha256 arm:   "89dbf7bde3368098d675bdaed0557b6f2d88399287b63ce9a0e7f1c6b457969b",
         intel: "5bc4c828bdd48add764d566d84f9c4182b6a3d91ecf5565ffbba5567f8326a14"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
