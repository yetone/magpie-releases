cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5701"
  sha256 arm:   "7fd33f6b54ca9ae22aaea9ef5ab0b1a5d2f36b023d9ffee562f9d617df9cfe85",
         intel: "46afeb466eb6f56e5f86bf1948038481f0ce6602a4f6490313e642c64b6aaa93"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
