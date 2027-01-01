cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8205"
  sha256 arm:   "fc2c86d7810555ba1c6ac112ffbff271c6bdb6153b15004901f81e266a3e8276",
         intel: "4b0088500c345c5f8150d01e160f3a8d36c2d6344a38eddb958cb2b39f14589a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
