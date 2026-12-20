cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6900"
  sha256 arm:   "48dc4c5ce75f46451987abb243b75569efa78c4290534435002e21ed869bbe02",
         intel: "fa22c584e95649165036033b22ff23f70d6ce276b277ee650311f11f95295ebf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
