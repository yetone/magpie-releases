cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6970"
  sha256 arm:   "254438a7ed101da4e9ce5e169b0ecd5b25e0f836b24dd069aa5e7a41da5936f0",
         intel: "58143d049bfd126b2ee114d1b80b87c6a37dcfd260d617be86fd3a539f145324"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
