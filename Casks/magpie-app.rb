cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7060"
  sha256 arm:   "5fd0e3502dbae5500b2b3cfb13a6d10feb7eb36db08c4c4084fdda6f813d69ac",
         intel: "7448daa6c5f22d558893e58fda4b4839ad0ddc6a60547bf0eef090ed5062ca64"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
