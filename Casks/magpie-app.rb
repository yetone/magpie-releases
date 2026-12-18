cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6701"
  sha256 arm:   "96cf7720fd8507914e7de1955c6d97c80663e6988facfeff80b2c9c3ab972ff5",
         intel: "cc93cc2d0958b99cbfd334341006464509a802db64291bdfc0e4a9359bdc51da"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
