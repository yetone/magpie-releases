cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7591"
  sha256 arm:   "9e2a7dfa2ca04d452955b323f41906da58a58831ecc1f80b3c0f1d9a2088343c",
         intel: "1c4e1418bdc257de62907ea9458ae0173100c53b30bb7ed3bca96cf34849713a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
