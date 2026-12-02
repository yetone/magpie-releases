cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5331"
  sha256 arm:   "9078c82a5138f3d594645e6adc4af670e23c415cf8378584959b3c0638c6dc5d",
         intel: "c5a146a124d05cf7ce9ed137a041b4e3ac3ac603507e13a502bb92d24a6592a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
