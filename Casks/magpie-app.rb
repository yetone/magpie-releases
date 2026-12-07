cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5892"
  sha256 arm:   "e2d997054238ebdad34170ebb091d52c3e92134f469fe47938b76df576ad9572",
         intel: "69c754905a9e5fe2c845af6574ad4cfb63e15d9fc67a69115b4e68eab80c82d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
