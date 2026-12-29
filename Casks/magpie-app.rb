cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8005"
  sha256 arm:   "74deb10e9b3b02de483fbd693fde99bc2caa81b38372bc72c421917eef2181c8",
         intel: "37e7d5ad7e0fc641c01e6a98beed0d3d82fd83c329241fc9690c7e79e8269561"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
