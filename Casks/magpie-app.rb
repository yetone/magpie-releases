cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7479"
  sha256 arm:   "8e999d19db2eae4a3eb7a07ce1626fa9ada7754e7edcbd8e7a08ae7c4de9ee23",
         intel: "1504ae4c7a699e252c3e27fc90198c6835826ff893c5a17b289875f3211d0ee9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
