cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6342"
  sha256 arm:   "b6288f8f3c87221c68b5aa35edbbbb462c760ad41ce09c506f89c2423ef910ac",
         intel: "f2732b848f99d4766109edec87d3fa92a6a60fa1ee30631ffd6a2312ea11478c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
