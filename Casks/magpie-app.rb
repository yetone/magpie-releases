cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6992"
  sha256 arm:   "5979427d770a033517b699d0f415011bfeaacc5637e07f2a01356b7f2ab5de55",
         intel: "8da79fc9d55bddfad24b8843fc84b6b8014d99e70963d3716102f78fdaadaf49"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
