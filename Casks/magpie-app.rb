cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7797"
  sha256 arm:   "62be84c088c70e2df4b7e3f2b8fe73eebcbea9ee3ec221f74b87f48a545daeb1",
         intel: "4641b364c65b6adad512d1bae6afc11ad1decde8e4d889c0493868e60059dcfb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
