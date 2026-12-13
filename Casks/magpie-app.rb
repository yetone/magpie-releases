cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6357"
  sha256 arm:   "15b78f0d4775af0c63780a0f24ed49f95442684cfa66091c079f124872b9acd0",
         intel: "54583b30eb9e793c287fa305cfe6fda8cfb11ab7e4801bc26e9d2532aa0cc5c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
