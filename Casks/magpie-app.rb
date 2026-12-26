cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7770"
  sha256 arm:   "5de196d6ffde835d561ae8d1e50672f78ea6db2625214a6868561663e754b6a3",
         intel: "34bcf7d12ea0c35bcdaa0d712de8ee7390c8f37b246c11ab7c1ae0ba24abae26"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
