cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5887"
  sha256 arm:   "0b132479b89a221705881c9a18373c07e0a01ce2acc7f73cad399fe33d1b9f70",
         intel: "c1a090abadd6daed73df62cbf99de5f2ac7823870718e8cb1d3ccf1f35277a3b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
