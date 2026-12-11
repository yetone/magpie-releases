cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6259"
  sha256 arm:   "0a02ec3cd487d0b6c410094362f77a25913659eb892e66a4ff25b08eb91b7a5b",
         intel: "8c7ad96061f02777523ab2b9084866d18c32ca89051a7efcd914109109882e8c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
