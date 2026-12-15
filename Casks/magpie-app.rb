cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6581"
  sha256 arm:   "846d94f5eb3abd23643a0806e0f42cab2a23315275b1c63070dbee5519e2ea0e",
         intel: "54bfb15232ecc4eb3660bad627e38e35019ad1780de87d036e3bf621eaf7ae91"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
