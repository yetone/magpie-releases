cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5754"
  sha256 arm:   "792ac8f7311321af7ee7741efa2572a7cf860591a84b2ae58b243fa65904e5ad",
         intel: "7fb40a7f72167a1c0c5c731740da3f2ae17d87061f865748e45fd35787815d34"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
