cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6264"
  sha256 arm:   "8bc792dc67d98237a9dc15c56d59953a5fbb3da3b93294bf6df37126b93250d5",
         intel: "db47d09acf8e3b9a91e2c60c6d775a713a48705a6a07bd711a2f7e93eaf1f6ea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
