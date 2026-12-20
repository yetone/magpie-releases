cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6941"
  sha256 arm:   "f68284e6f6fb4ddc3da78197e5579ca5975cf1df66f3f5fc8922578290b1ddca",
         intel: "070aa47bfc40644b27d363f1d9e2321c97a921fee8307c1d6b8afa11a776a0e8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
