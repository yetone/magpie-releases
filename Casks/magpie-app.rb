cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6421"
  sha256 arm:   "5c6024cd0c0b224a10dfda2ffbba39fac723e75c5837bbf914fed5bbf797f734",
         intel: "4f0a7ac1c986d40e4c47c345687b7e091d69720dc2f90767f6600079202433f9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
