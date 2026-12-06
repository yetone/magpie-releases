cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5786"
  sha256 arm:   "c259418a69f04b8eb637296ac794b4fadeebabf3577581655c61632b26425440",
         intel: "41007b2a8567d3e4a16b82769d8a5854122a3e71f5e6941be8b71892a9e047fc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
