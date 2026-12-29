cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8004"
  sha256 arm:   "9599bf3a4a48850c73b8b16ba315828559684bd2dde34f9ef7192c0886689fa5",
         intel: "adb0f92539924a68b1333c4915078a37bb03a2b709e8b7109a4255d0041c72a6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
