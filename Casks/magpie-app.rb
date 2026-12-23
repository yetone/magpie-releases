cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7255"
  sha256 arm:   "c91c9798d0c95ab9b819e21df00964e6017761c393f1e1bb0311965f7d6627d7",
         intel: "e4cf34ff1ac1d42307cc7d79998f0598bd131cd10af9250167bb02701790ead8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
