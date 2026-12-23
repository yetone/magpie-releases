cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7272"
  sha256 arm:   "898176bb7f16cd450eb49da611237dd7961aeaaa28f3d3f42578a0e3c85efba5",
         intel: "8d6d420b685df4a1190000a3fbdfd1998ae0cd25a6586a281d83cf1a20037b58"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
