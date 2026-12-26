cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7773"
  sha256 arm:   "d4e0a9a986b6bc0829b13a37dec0bae12fed0e9c7045f4e811828835a0957f41",
         intel: "9bcd9d8b899435dba1f096771e568fc38f1bd378b43f8a6463c031df6b086b55"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
