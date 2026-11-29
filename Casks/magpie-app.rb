cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5087"
  sha256 arm:   "00f366ece8be748c0a0b80c2d61b8fa0a24f196c06c48f4befcbb7333174f9e2",
         intel: "b047c7d27b5cc412ff878b6558b41822692b8a0a1a5a2d480de3c368a3b5050f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
