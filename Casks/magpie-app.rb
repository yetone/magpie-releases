cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5675"
  sha256 arm:   "05e3c049b63ff8e5f0c79ba7fc8e2e38ce3bb184ace02d2f6249e6a7871f3a65",
         intel: "a732ab1b2b4cbb474716cf777a5730f7cdb5aaa432245f502f03a681df9a18c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
