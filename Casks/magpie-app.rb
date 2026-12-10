cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6091"
  sha256 arm:   "2cab5d4040a8f9992cbc4ef36c4d4e71828f45d06ade2d34c19d409ba42fdd7c",
         intel: "7edef75a7bc5024d9ffaa7a510d5ea37c3ed76dce6b2718b41618d0b03d79c14"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
