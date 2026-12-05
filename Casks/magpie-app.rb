cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5756"
  sha256 arm:   "db6af9b372d6a3ed72fc897c3fa77d5c1283071bf8d897f361995a30649a8af4",
         intel: "469f2ab672873d0b6b65438a76c973fce30842b2a7a5c933f0ef2188fd9dca28"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
