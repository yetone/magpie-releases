cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7441"
  sha256 arm:   "b74044663e7ed666f62788aa0f1915912e999b068657133c0146195565456371",
         intel: "95ef269ccdc7c09dbe67152bf9407ffa2b7026c1720f217fe0b3a0ae3ac2d36f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
