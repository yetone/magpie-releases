cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6330"
  sha256 arm:   "2928e23474f359ca6047eec487a8c1da4a1a6c147d1f01dd0a5ad9f447464cd5",
         intel: "43d70894b0a846448b2965a5f4a749c3f2323e93de6e251d38845c1abd7d2cab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
