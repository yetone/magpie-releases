cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7070"
  sha256 arm:   "9e0af08e8900d30f04132892d9b0280c929b45728b583e43f45627d5de4857f7",
         intel: "cc70dada0bd215f3017e69b404f82fe1eabeab7b9bdc7251fe3d74b33403b5c4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
