cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7053"
  sha256 arm:   "e792248edf39b19d83f3c2837959d25d692cc83de63bfd9be13bf0afebebdb94",
         intel: "3b4d85b9b9feafeeab0c6a015a9bc377b138c40299608d194b58e3a4c80e56b2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
