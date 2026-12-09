cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6012"
  sha256 arm:   "779afad99d3b0012cb8264389fc2e9c4c784942d0609c90f127a3a0d359bfea9",
         intel: "aa42efbd8dd908a7511627a2ba6046fb5ac1bb58487b5459691adb5a4a2f421e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
