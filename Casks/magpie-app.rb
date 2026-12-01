cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5312"
  sha256 arm:   "b1a219ed3c23db3a0ed8b6c5de7d63e1c152f2a83cfa909faae00a387761e4be",
         intel: "25166dad5626e30b875f689a5a5dea1b3502696d9172b97d4cabf349bce2af66"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
