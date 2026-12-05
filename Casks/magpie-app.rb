cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5773"
  sha256 arm:   "24c6299f26faee30a29599bf7092ebf56225d591ddbd85c220f8f930422129b0",
         intel: "378c5e9fe35b8059914ddd8193c147dc0ae7d90cfc385272eb27e7634c2f8ce9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
