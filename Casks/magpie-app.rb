cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6955"
  sha256 arm:   "e67f05602a64b4dc2c9d97bdad683e3d49d236d9ae520333d5fff89f08223ad6",
         intel: "7a8ae8f097570af160634d9af03588e30e39f27d1ab2d6511bc25f6d54c234ac"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
