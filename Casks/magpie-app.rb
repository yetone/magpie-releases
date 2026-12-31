cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8159"
  sha256 arm:   "e7e90a531c1fb0405a33cc4544693eeeb38a54110e8eb145293a5ad1f4d3c80f",
         intel: "cccf87861fe6abb4d609b0a1fa7365cdcb52b58dede191614b3dd515b9e99d47"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
