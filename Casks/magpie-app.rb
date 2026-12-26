cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7756"
  sha256 arm:   "6e3a3f8cc7b38f9d95d54ab8f6d99a246a90de88f10b0893a6f1abd0445e5f70",
         intel: "3c03c14bb39b9bf66d3e57dcd0ad96198e1cfd9cfafa3740e7b458113946c819"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
