cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6396"
  sha256 arm:   "8e5c3c6e382b411867f09efb943358a029142150e42588c65250882f58a1fdd9",
         intel: "f9df7540d0b0d4aedd342fbd55223539a60925f651d9ce58af32e85a53d129fb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
