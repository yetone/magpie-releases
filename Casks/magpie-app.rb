cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6525"
  sha256 arm:   "ca41342d2683e7035129a2df7927f0ff9d38388c3e6fb3911a797e3884b36561",
         intel: "6edd5e5ee3d404c43eb50b4455ee5dfbac1264b9f6f8bc48f59a6bb153fb402f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
