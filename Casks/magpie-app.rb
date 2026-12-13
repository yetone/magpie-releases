cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6356"
  sha256 arm:   "7e131799ee25114dbb82aa99ffb9ef6cac59d3b9b0059bd5309164f77726ae4b",
         intel: "2f5f7e7c241c154fff21644a53b17221efd39fc44f9af42b8f5810a2ef327099"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
