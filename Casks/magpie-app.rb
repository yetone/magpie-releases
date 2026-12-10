cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6143"
  sha256 arm:   "2e9c6cd3bdcfa18dee64c15618783dc6407dfd3324a74c26f1d22e629f3a1bdd",
         intel: "a6d1c9d505dd44df1c88622d530fc578352660b4a1987c2c3fc277401a79a6ba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
