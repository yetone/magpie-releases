cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5097"
  sha256 arm:   "39fcb32f16b309587f4443119b04d5ff31d7979aede1b15e2e6b6da932498c5f",
         intel: "ad6b53837e5cd56c30e1f7be2c4669db8fa2939e58365029e2a600e176e9a3f0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
