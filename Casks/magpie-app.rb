cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5479"
  sha256 arm:   "605680dc058ee3d971d9830df0ff19c4c39327787077afb68a09aa1207b3830e",
         intel: "3bc43014304a330735debce6cb281a4152cbe09e6252e59b931fe2ceaf1c9b6f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
