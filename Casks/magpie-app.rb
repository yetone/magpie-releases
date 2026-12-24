cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7317"
  sha256 arm:   "56f800be01c26dd66ec6aece19e3431baf3599f4bd282eb2c27b9d3da3358d0a",
         intel: "50f4885202a1c6fe6879ea4218274138a70767182db4eeb03607305ebb93e5fa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
