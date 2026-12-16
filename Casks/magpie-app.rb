cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6614"
  sha256 arm:   "b38902354156e8a591ef31fa7cdf80ea6e9b98738e35008d09c18823271be862",
         intel: "a016469823aa04ee4b1658dd9653ecb723766f72246c82b1638ecc612c2875a5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
