cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6878"
  sha256 arm:   "3fa6081afd6855f4866da9f2b641647519b37d1d7128adaa16eecba89be670e1",
         intel: "1cb187ac8c8ee6dd1e176bd7d30a382132c7fe46e11c60448126cd6cb4cd500f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
