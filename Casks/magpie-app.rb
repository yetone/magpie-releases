cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5316"
  sha256 arm:   "ef67433a7a4be0371ebafb9ac6b3fe2fd2736a98600a51bf2e059f77a3e1dc8c",
         intel: "4a7d68427d1adceb42cb2ef81b848e19ea7f5b00b3b402e0b55231bfbc3c3353"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
