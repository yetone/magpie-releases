cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7628"
  sha256 arm:   "9f7c8124b70c6ea7e6cd7e8fd6bd5f97d168beb47441953c993f36a79cd3a425",
         intel: "51972260ae0937331a1cd4e4e5145e0def9a50c9e003b8725ca484b48c11d509"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
