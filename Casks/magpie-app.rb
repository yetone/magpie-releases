cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5560"
  sha256 arm:   "8ac684dc863e87de2eb91e723adfba4f254a8581a247b98ce2355c4f790b576e",
         intel: "df223fdda03e17780035158eafa093e0599d6b5d2f0752e84669a0acd4e591b5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
