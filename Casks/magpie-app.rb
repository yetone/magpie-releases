cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6635"
  sha256 arm:   "32e7570dd09b8f4e4e43b617ee39f070f62f0877966fa0f484d4926e7966268a",
         intel: "0afe7ba6fd65943ddfec1bd61d9fc8ce044f118efaacc235937e2f6b98819e81"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
