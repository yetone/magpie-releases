cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7375"
  sha256 arm:   "2a9f3e8f88faa5d843eafd57d15ebea2d6a7c8b9590ac4749515935e9d2ccc51",
         intel: "f99655c9b4ba029ca426458697b75d18b628cb4f5c2dd19779b97e4e0ec6fd9c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
