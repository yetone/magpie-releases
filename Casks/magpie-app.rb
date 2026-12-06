cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5838"
  sha256 arm:   "8cffc9781f727175f2f78ca5ebb4583f988828e86cf26a58c3023eb56484e1dc",
         intel: "3a7a7f6659dc23a64aebc4a450bc6ed15614e0710bdcb91385d3cf6c8ad225e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
