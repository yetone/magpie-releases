cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6121"
  sha256 arm:   "3a181c0764c3f4b6e801cca176c4535a8e67511132ffcd17c07f7342198babdc",
         intel: "30098823639cf4aa575328c60233ff95878773651a071bfbd9418b89260af388"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
