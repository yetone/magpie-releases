cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5354"
  sha256 arm:   "05dafa2bf0c67c293ad1615ed00d0d2a986f573bf1df3353fec3e67fdb1c558e",
         intel: "c897f70170d7650590b2f9d198bd7ed3bfb95bd7ba8fed94df98f3e5e1d0c4c8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
