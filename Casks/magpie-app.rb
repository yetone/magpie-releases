cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6934"
  sha256 arm:   "7d65b6873fe8306e91aa48b1f8dcff0246c0226026805b30d0206f410f72a068",
         intel: "252f527e10ab56ab8427283e97e6227e9617bc3ba96428c223bcb6caabb40ba0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
