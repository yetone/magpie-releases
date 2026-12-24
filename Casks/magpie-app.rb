cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7515"
  sha256 arm:   "1d9d45ad7336950b9d1ee70687afa9ba03834917222e2afa253016d9567b6aca",
         intel: "30d43ed54037f2f2bfe8c74013af0cb32cf3da99d6be547137f61da867a29824"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
