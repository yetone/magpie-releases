cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6317"
  sha256 arm:   "86434e53b3b43c330f8322fd15dfcfba1a3bc529893a3ac64a116e4909669b86",
         intel: "c66f4b13cc1b1514c9f586288670da5f0888f40ca5b1913c2c06fe891d53fbea"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
