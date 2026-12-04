cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5635"
  sha256 arm:   "69a8131518ab4e7bf89af96cf6bd6cee9232fe98941365035dfadd705cec2d2b",
         intel: "1ab4b3c5354fbc49d3c857345df1bb3064d767656bb4f545ae6a85fcff763299"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
