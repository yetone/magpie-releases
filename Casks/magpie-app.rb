cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6737"
  sha256 arm:   "833d49de1935c4b358381f97f92b974149038da46b16256eda1ccd03fb738b18",
         intel: "be06d350eedb6a7cc5bb9180430c95038fdccfbf35543afa0d92e06e00403940"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
