cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7796"
  sha256 arm:   "aac3a3457241af4b12ad79b5a04d4cc91bccff7e4ae07b05997e972d7a5203c2",
         intel: "e4ae5c839708d5b123951af58bf968816d3f1450b15af75a0ce73f4fd2f1bf70"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
