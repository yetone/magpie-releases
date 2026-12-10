cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6094"
  sha256 arm:   "b207685b12e9088f52f1234692493531cf058ab7e12f88aac7204413fd3ccb9e",
         intel: "dbf3ab8265a4d19d5cb2a2b47c23d829782aaa107be5781a93fe461c1a84c28e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
