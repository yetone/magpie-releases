cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5130"
  sha256 arm:   "2891b7285eda854eb2c82008b7b1af8e51af3cc2855b928fdcdd79bfcdc07c07",
         intel: "3776d4b1aef2ad9e3d30f7e47f2632a24e9628ca963c84cf40fcf25e52d2705e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
