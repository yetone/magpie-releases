cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6170"
  sha256 arm:   "2b1ed8410260301aaa6de7fc0a5bc2e15d2516c343de87fffa3db4747bb7b06a",
         intel: "23c67ae86fd097990a7e4be47fd16fea4935c4632eb4e442e6ddef01758c3793"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
