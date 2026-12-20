cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6902"
  sha256 arm:   "ac308be9db934cadf74ae9d4355cf7617d8332ee60a6bcbb423d37fa886b190c",
         intel: "312eb654b85acf0c612b9984bd22de34da5b87d0ae160e82266ae7216ffb8a74"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
