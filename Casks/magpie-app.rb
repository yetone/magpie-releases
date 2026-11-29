cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5115"
  sha256 arm:   "c709c7a45c8f14194c56cea3cac8f5f35210012d5c0e6a24f6a8a9205cb76703",
         intel: "b6bd987df31e928c3f55a733f2d19e95a21497e468b419771d9c5f93315e5510"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
