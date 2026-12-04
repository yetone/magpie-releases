cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5661"
  sha256 arm:   "7f7782317e13cbeb0d5a422800723d668a6c1f4aae9ed023dd1b1406a45dcb68",
         intel: "9cc8cc250a37119157f86bd79337931b80cbc488cdbac86fbf7fe38d2b113740"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
