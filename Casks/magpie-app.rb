cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6952"
  sha256 arm:   "641add53ffbe78401e2a6aa23765c2d4a6370ab823a52ff03298321dd4d1b6f3",
         intel: "e98db66bad806c1de776dd34069ce6ae63a26595ad321640df92ad38979a3d6e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
