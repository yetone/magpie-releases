cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8274"
  sha256 arm:   "de6d73a82c78cb326dc18c75f8b8b1c331a62ac6e6601956c6196b78e90e1068",
         intel: "d110abc23cc4c81b04eba7640a9f91b3fa6d3cf583cd130580c66745d0e15ca9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
