cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7529"
  sha256 arm:   "4a6d884c0112b6530ec66c95ac2ee2aa8e0b4deba5b98f7cefb7994c1f5f9311",
         intel: "048c2f07cbcf214de34b050569ea1322186992441c4142374f98ade23a65fad3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
