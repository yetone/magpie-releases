cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7166"
  sha256 arm:   "7ba597ed6fc71bbdba02fa0a15c7a293c6887a96d95dcb57cc99bb5d0b726fbd",
         intel: "3df6451a30375634a4674a54b5632261fcd823f4e4bff8995f2da24b4a7b8c24"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
