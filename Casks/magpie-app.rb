cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8107"
  sha256 arm:   "6c3b3887e784f164b39a9cb4939f8fb19499d2fe864d081b157fdc08c0878ee2",
         intel: "91bec117014be9707d1720bed291b8c26ca84043a07ffe2d40cd6b4e9efacb27"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
