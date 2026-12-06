cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5829"
  sha256 arm:   "6cb10dbd15acf489171076d8a6b0cb361bd2206d015d79b3aedc45180ace082a",
         intel: "78084b2273db4f0835b75c1e7f71d492f095848aa1e1c061e19ca7387929f57e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
