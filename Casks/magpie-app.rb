cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7508"
  sha256 arm:   "cac630b7ca5b6c479097734c80be5927b85c716e1fc7eee86d4bec94206a4245",
         intel: "389ec669d006903aa14b72c62c461f810e1562561af8f27ff4a29c8cae5d6604"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
