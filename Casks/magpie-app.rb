cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7274"
  sha256 arm:   "479e07801e0142c84a946cc1139d61ae0235aaefe7079a5940bd334a3883512e",
         intel: "040a2604d3d0fa08aa808d6db05fb0e23e53b06939f8a4a1829fe59611d4ee60"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
