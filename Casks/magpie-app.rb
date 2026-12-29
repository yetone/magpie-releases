cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8023"
  sha256 arm:   "db14079cfb263cb62fedb7671a7cb2d3581e129647fc78a4ea5e2c6e9bc5d365",
         intel: "cd3b903587a32fa6f5063f40e919cc331d37be522e09b8d0b4fa2852d97f3440"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
