cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6839"
  sha256 arm:   "008be2bd938fa3fee24fa0d5a32f2c2365ddf1bdc4e07106bd4c04e28a0535fc",
         intel: "c82cab620b2262bb7164f08cfb53d39b492adffc01dc56e3ba1b455a9ec30778"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
