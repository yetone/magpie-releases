cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7267"
  sha256 arm:   "38c115191dd82876b9268c2d4c1c8778ec6a59e4f05e148db0b85f38905c1789",
         intel: "c15e3a4168d27bc9c94906dfdfbe9dfeec64963f6678f676f89545a81ef1e090"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
