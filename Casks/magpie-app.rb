cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5750"
  sha256 arm:   "36d0e7d6e27970f9f6bc5bb530260d8ea21ba59136b72ddfe888c3e4b01f6348",
         intel: "c640c6ab21c4113c7acaefc01f136030d1be434b9fd5a9161eab0d3fe934a164"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
