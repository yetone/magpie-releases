cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8187"
  sha256 arm:   "64a6486a4fe6219f836116024ce086ff787c12f9f6794208e374b55880c1dd42",
         intel: "7d73be2d30eabfe781b7daf9cc7598bdc585233bf6af1c4ba02fec93ab9251fd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
