cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5905"
  sha256 arm:   "b26a955dff793ef608ef4acf2cdfb6024295801d3e4d9d3ef9aa4a910a71d97e",
         intel: "9ae5d8e9a0a2e0a858e637fc63feb8d5006a66b133b768d7b0aea980848ac381"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
