cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5877"
  sha256 arm:   "818cb6bfd64ba34373fc50866d4b37dc4a08c2b9d66383fc3a83530314f8baef",
         intel: "7b36a245d75fc1b8b59276e40014eb570b91cc99a5598ec52b8d9f7db0598503"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
