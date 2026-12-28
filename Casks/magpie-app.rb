cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7901"
  sha256 arm:   "850a8613dc4dcf8037fbd7406ab2b19f04dec2be456636945136f5656f9d286b",
         intel: "993532bd7ddca90d7d2400ffb22c36e81072e9782d946d322f4c0ddfe47f14a4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
