cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7947"
  sha256 arm:   "79d55a289ea9dff2e7fe4e57dbdad49d62041089454813a0c64f7d62d6df696d",
         intel: "4d76c296f8bc4dc585a707833a15b2d1cc70a62a41d42851e836c4624ba2da20"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
