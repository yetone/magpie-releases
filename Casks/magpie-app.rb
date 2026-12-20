cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6914"
  sha256 arm:   "e5167558f95e111a1e9798fa75712c8a276ff23c62dc89d1e8741ca29f10c5ae",
         intel: "4747d1cd184fba3a4cf4e0e0e6bd76f6c5968475c92120570de8b7008a564f76"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
