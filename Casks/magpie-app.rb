cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7410"
  sha256 arm:   "dcc6672a141888fe90ec8177eb3bb3f7dcecc7f831ca5ee6dbdd33dac83389db",
         intel: "08a7110aca98d1edecb072d2251da3c25956586ff3aa361a1a3331c9138952a4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
