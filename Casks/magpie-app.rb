cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5366"
  sha256 arm:   "9d0a50fc8e2604ee1438c2be94c99502932997e25c39e79d80d8febf7fbf8ab9",
         intel: "a69c3af9ec1663f16b20e8d612b1820361c04ab6743a5dcec177783a15bd82b7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
