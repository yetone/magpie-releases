cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7167"
  sha256 arm:   "8b4e257abaeb401ed51ef8b1965d0a02f452a7b8ea1459b4fce8b2dd32c3f36d",
         intel: "3fe6f7259080671beca55afd3ba47cc6bdda0cb31b22a36408bf2a91325f01f1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
