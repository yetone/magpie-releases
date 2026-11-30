cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5189"
  sha256 arm:   "e8d2a15f66b444a77edc9551851661f2434f3216e451d4513ed9e73811e402bc",
         intel: "a090a736dae40522d529214f5986b21246ac988db4be2d49cc27d843572547f7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
