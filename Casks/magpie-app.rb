cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7558"
  sha256 arm:   "55c0c91893362395b0c4a0b626e56481f88771bbbc7d0d0730e92b4913e91c10",
         intel: "bf337926b09d4c5bb6247ca6df188e02b725fed15ca2437771833c6f041316bc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
