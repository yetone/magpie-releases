cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7092"
  sha256 arm:   "f57c515eccbf3e5bdcfb7c8387cff570644700707359cc3648d96d2853a02297",
         intel: "e05be290c5d1da09806cf81f9ae29b20d47e70fa675539af72b226cece8b28bf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
