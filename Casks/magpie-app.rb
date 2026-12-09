cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6013"
  sha256 arm:   "7eac6108110fa9bb49a0d0208bc7619b25c0b1015a35f476926c0a6f6f5e56e7",
         intel: "cb4a28d9eaf5d45212319a86faf608021fe3f59c2486fdaad7582e4c19a018b0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
