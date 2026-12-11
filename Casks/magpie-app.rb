cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6206"
  sha256 arm:   "e327d6ba11deed73c38ad91e8cade3431c4f9dcffa242104e33d7974e891951a",
         intel: "3476f0113458a917562c9e777c786135c2c4ef5378c5c4c25de2abc34d25ae0d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
