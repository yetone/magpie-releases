cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7311"
  sha256 arm:   "04f57a1cb946de1a707af3c4b55d749718ea48c5a0bd30ee3fac9511b9b281ae",
         intel: "1f1bfd676b02491859c00f476518cda205f76e97645214b5b8c627207d464140"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
