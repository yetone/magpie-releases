cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5705"
  sha256 arm:   "92ced68bd4c94a8a3eaae077f977f5ff5ea5d745c7f100be2d8d1beda8856f7b",
         intel: "8420f3b138bd9f3110053c9c028ac6ecdb3407c30d321c2f5e28ddd9c65a41af"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
