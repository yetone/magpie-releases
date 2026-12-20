cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6984"
  sha256 arm:   "d2a057f69d69214f24a569b1817338bbcec5d2b215271e8e1d1c59d9813506e8",
         intel: "2a9d2bade565e3346e35e18875fa6e4b29655e23b2065435438b5cd87ebe98d6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
