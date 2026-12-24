cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7309"
  sha256 arm:   "4d72841044b9d7313526aabdbd4bef279b1c16cd9530771f17d449edd6ca9c51",
         intel: "d92de5fd4f7a7c6ad6cfd3f06356b9742de4ad6fbe6e7b184f162276db793b55"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
