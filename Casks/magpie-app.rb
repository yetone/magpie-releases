cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7406"
  sha256 arm:   "3fd4d9c889225c6528061d5ed14ec4596dd311b2e7fac2c050a757b6413eef20",
         intel: "05125b7a62a12f4bcd7a3986c06cb9302d04d9f3e84a20d84aa23bbae645672b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
