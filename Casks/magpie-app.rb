cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5830"
  sha256 arm:   "152d17cc9fed2b8dfc0ad0b9af1cb39f41e946f48196778828c71cf77a3a74c6",
         intel: "dbab361f14e41cfa481175b568f49bc69a8e02b6f3cf45e170f12c8d80f20b99"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
