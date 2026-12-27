cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7882"
  sha256 arm:   "0a5b3a3387d7489cba50dcd96057ae9facf1386ab43d5f9348e22f68f1653cfe",
         intel: "df4b65b4a858d9ade13c9e5cfc4937f08aa5f5d341fc8cbd3b86808029022ba6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
