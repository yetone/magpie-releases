cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6690"
  sha256 arm:   "7b281061452c078387e2e8e0a2f8a0988a7a54c47940e355b26dec90fbd3d848",
         intel: "aced8a50ea0cf5995df9752b667e3917eb94549b4d1fcba51f55894ca409eea1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
