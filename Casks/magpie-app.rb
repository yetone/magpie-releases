cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5711"
  sha256 arm:   "de0fdee5b6e4095041722c617adf403f73ad79aa6c201924afad2593a7db7b5d",
         intel: "64493639a7635d6a34cbce97f5c5ad19c083bf504d14d5087fa0959aa0b8b63b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
