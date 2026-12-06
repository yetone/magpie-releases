cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5857"
  sha256 arm:   "f809a7b08b5be7ab70f4534c6915b2f939d1545c92d112c5dc80867fad99580d",
         intel: "6b40c0f07ba47972f9a2696671545d5a72a107adb1cf68bd3ba9956e1b415faf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
