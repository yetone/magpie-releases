cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6763"
  sha256 arm:   "f3acca8e9d8cd5169afac2f14fad6e923f3e154ff044bc4078dcbd36768dff6e",
         intel: "3c5e05f8b7a9b8f894bf57df81728fb2029f5a0ae61938b019d3ccfea086ecd1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
