cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7051"
  sha256 arm:   "3449bc81c9c316bd1dd3f2c5856032813cf56c03bfd02d5b013c8f65a548973c",
         intel: "af75540063b45f7164877703dd41c01c0273ab2c3aff80a9c8993903cf8ef66b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
