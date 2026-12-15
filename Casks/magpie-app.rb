cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6532"
  sha256 arm:   "bff66715a5e53afbf9dd53b06c7b2eb8263950124db11d6836af0923440b37cc",
         intel: "120d56ec970ebc30158dffbbbd25f4ebf8b7834b0cf640867d893b6bdc27be2b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
