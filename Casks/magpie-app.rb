cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7266"
  sha256 arm:   "cc932d42a2c96f1a0d8a5e0358cece88f2a63ae303e041d9112024f56b0ee049",
         intel: "672abb2b1d006a95200906628481356f525a54243ce91df2cffe014cae8ab252"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
