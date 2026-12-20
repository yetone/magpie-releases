cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6864"
  sha256 arm:   "bd69fdfa0afbb7fd61d51279abccc519e7cb61d8a59ecf301ca532790d0f2466",
         intel: "82c115d771f9a26adae1567ebbf56134d5fa6f636385a2300d50a1c46289704e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
