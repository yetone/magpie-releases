cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5352"
  sha256 arm:   "52c9388131e3db4ea486961eae09d77042e038e0459c47daa2c1aaf493248560",
         intel: "6c1072595f9b6779f27bccb5fbb68d2ca2a286cb394285f67edb922ec690f954"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
