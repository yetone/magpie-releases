cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6401"
  sha256 arm:   "c992afe680959042951203a435bc86f376d0ab558e1013cbe78d3c7587388d2b",
         intel: "1705616a049418ce35b1e4a7950bdb1602504850d7b3c0d1bf26934846fffa6c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
