cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7259"
  sha256 arm:   "072fc3835933eac1c98f71ee7f7708d94e33ab2ec91a4a0c5a1272f40ace085a",
         intel: "35d0f3ce8a8ad7c23f8ace58e0615f7422df03b4e85903ca039d8dee89fecd84"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
