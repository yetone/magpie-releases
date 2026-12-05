cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5764"
  sha256 arm:   "a79bdab7f0bfb122e1391876bd8a70766b0db1e54f534f8011ccdc2165760762",
         intel: "a592a665029c3173a0c8977e86d45bcae528a1a8f8522fa3ff27ad8b5654df07"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
