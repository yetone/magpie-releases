cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5930"
  sha256 arm:   "7a91009dd0d4f64242d2322e77e93c9e2ec2c7a233b3f8796d04adbebb5d988e",
         intel: "f7db1dce19e9f0d5ff66186842669774219b500f53f35b75948a80cb7beda481"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
