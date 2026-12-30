cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8065"
  sha256 arm:   "9e80d1b2ca7bf91b48bef5d647a6a5f4ec68a5b8021f2532b0d6d739eb92f592",
         intel: "c929ea2a5bc50da679450316879b75c23b5e273fe887c96c8c1408ba70e92a8b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
