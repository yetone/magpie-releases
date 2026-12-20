cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6918"
  sha256 arm:   "21efe7f3493e6dd6594d8681730aaba3c3f02554b3921825bb064a6db7de9385",
         intel: "4c1745d45557a5df03261e6c057d4ce1c8e02a573585cd30d1c002380b44ccbc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
