cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8177"
  sha256 arm:   "2ceaf2a1b988b089a6a5bdd97e59c5c41b9ba414ec2d473a0aabfa168248e677",
         intel: "e49065c6b397a7b926e31f0297aec2b6b1292fbcb71d4e7fe9c9f823626874f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
