cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7979"
  sha256 arm:   "a5f6ec9d6907e4810db6f675eb44a30338e594817382bca1c00eb3317898bb76",
         intel: "0a959d052fa5d486529f21237bb11057b7f21cb32758f0d755d6aa7733f1d995"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
