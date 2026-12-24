cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7481"
  sha256 arm:   "4899421a3681f70744ebdf605d26a0fe22cdffba1c2fa0306772cdc85033348b",
         intel: "6b69af3dfdd45eff620e7ada1425a3a5efdfa855c1e2ad20c5b3b09684413306"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
