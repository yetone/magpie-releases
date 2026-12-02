cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5436"
  sha256 arm:   "91cb95ffa9a0745336932eadcd011ffe102663476df943cf6b820bc06a60034e",
         intel: "d423e67d807a244273bbd0c9b800b06ac88671e8196ba058a4415a4f62205df7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
