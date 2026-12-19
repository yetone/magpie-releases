cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6754"
  sha256 arm:   "a7ad8d8177f2a64a6611120be50462cc623f00618c99f09930b1ff1babb10af8",
         intel: "d2fa0d4ac5bfeaed986b49eb16173fc8eb9bc702f4482d233c067f26359473ba"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
