cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5591"
  sha256 arm:   "7e629e4d0a59f2c0c504d618d780df679f267e1d46a294571589ecc1f3bdc898",
         intel: "14d243b00c7a65cb2f5769bb065cea85a614ff3c7d7ddd5274a5a51f765f02cb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
