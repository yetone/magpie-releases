cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6443"
  sha256 arm:   "fac6bd6a8308176644e14c47f6188aa8d6146417ba6f7b3dac48769253414785",
         intel: "bea623fcf5d23ecb52b23fc5628acc81e41a56bd552551ee8c7d1f0580332505"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
