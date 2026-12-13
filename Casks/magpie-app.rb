cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6411"
  sha256 arm:   "d3f5e70b63f1560127b8bc11b9c21545eb8ea2e529cf9242daf6659e6d5f7271",
         intel: "cf99457dfa7b10b3080d1205f850310c97b7e535f4499f512b04b232f66d5dcf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
