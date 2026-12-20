cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6931"
  sha256 arm:   "dacf1601920f4e094091110a7b203199cc069f8351100d3ecc783affd6e423fa",
         intel: "7192c9c1b22d573675d27309bd70f68979eb3148b4084960a12185b9611056de"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
