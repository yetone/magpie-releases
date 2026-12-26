cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7779"
  sha256 arm:   "7eea882532577d5150d4a52ee2e1486490adebd5daa7c81034e62d2a6ee82300",
         intel: "36294271234c2e5721677ab3ffc3909faba95cb282471ff1617208de44cb692a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
