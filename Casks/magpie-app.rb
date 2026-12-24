cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7322"
  sha256 arm:   "d1daa6cfe867343f8b6e280e7908d4c04af41ac7e5b5c1d89747f7d305651a87",
         intel: "4cd7343265394f2887080d3b0963fb038b4d021822a4522d5cf8890926acca95"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
