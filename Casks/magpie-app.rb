cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5767"
  sha256 arm:   "f00a676758a1446a6a6cacaa6a74bcdb22294b16833b241e89c2b8426a67f053",
         intel: "f0ab0d2790b896f0e3b9d50918fa13f640a6976aa9046249b8879d147506bbb6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
