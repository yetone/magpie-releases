cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6056"
  sha256 arm:   "081ea99d6742fdc9e6358147d00bd9f1a1f333dc7859dc81049431fda62e33e2",
         intel: "ad2d39c5f87f4be3653838b21c0430584bbb560a273fc8308c2aede4560c4329"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
