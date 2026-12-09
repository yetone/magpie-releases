cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6031"
  sha256 arm:   "1faf7e9ea9eef84fe96bfad356dbcb2a21f504c41332f2319ba3f92e9172693c",
         intel: "03c21d1b7a80fdae070e07af52221c90569c46a7ea50a0ad1b7335bf26a35777"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
