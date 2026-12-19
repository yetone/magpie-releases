cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6740"
  sha256 arm:   "625fde56eaec7fb07fd289f7dd93db4cb5ccaf8aaa907cdb2d3d4eda71ca6e7d",
         intel: "31dff00bc241c51acc1e2df08412de47fabbb6c60ed31b941add155536ebb869"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
