cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7777"
  sha256 arm:   "ddd7b1490c98f23de4626f503e58fe1514905932c271ba4d208d2c414bd8039d",
         intel: "da7f631bffc3d5368b44f8d80b2d7d21d6e8a61833fd6866c5300ed127337bd8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
