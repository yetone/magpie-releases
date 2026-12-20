cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6948"
  sha256 arm:   "9a042b1ffc4aedc3fe2c1e7f2f8a30f241a1da6fc56004151495bd9fe99a4bda",
         intel: "59ff38cbdcc54b503483a9c60217913c8bfc0ce0b2dfeff068464c8a26ba8f9c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
