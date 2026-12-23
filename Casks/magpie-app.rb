cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7305"
  sha256 arm:   "9e7e2f7421bb15ac6b9f0fa4a0b7b40510722f9181d182edaded3f499441ad40",
         intel: "d148d8eee52f8a2bbea0b8359059ff4ac100be2815d698bb29785368a0b338a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
