cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6505"
  sha256 arm:   "b2bf54e4f20526b805f28ea96bb33382e0f04c93cc620b120722b8841e65d0c7",
         intel: "b3b4aa7d9655e644decfa97b8c4d02ada119350c2429822793e3a09eae9225b1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
