cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6203"
  sha256 arm:   "5e32a41a4a2249adb0e92d7417d7fc54d64e3a4e686173740a21addbe4e876c0",
         intel: "16e14263bfa22bb576c130c3c1cd1ab5cf013cc9086042874d37a7e7e4cc68f0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
