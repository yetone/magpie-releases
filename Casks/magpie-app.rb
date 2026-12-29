cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8019"
  sha256 arm:   "825955cbca4cca9b626568823fbf29adb3085b1b4694af0021a030797e01505e",
         intel: "733b680adefb944f6274be4770246cacea1fad569d8835d43b9b3b72d2a4a335"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
