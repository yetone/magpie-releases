cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6724"
  sha256 arm:   "ca9fc49e6498cb63260d7daec0392dcc7aabff3bb1248de1585570344511d07a",
         intel: "f9f82fc9c1334377ea47939c0dcddcb01c34983c4117cd73835a16ab5bb6c9e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
