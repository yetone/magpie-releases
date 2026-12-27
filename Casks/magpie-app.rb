cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7864"
  sha256 arm:   "5e44761ed490f5428c76f52cf415dc6f50a002c2a96ca70eb8747d489beb1894",
         intel: "c1e1456537e54cf1d73a11e6d4a5dab299feac95e29afed5cd9f728978040987"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
