cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5729"
  sha256 arm:   "15777f3b2735397caab377baa4f02205e969db3e754c777784b72b3e7dd87951",
         intel: "63a791bcc934641680dd2f87c0ae378fbea0cf7293c7150ef4e4109fc2aa59e7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
