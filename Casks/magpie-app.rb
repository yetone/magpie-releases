cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5442"
  sha256 arm:   "f51193db5456147b41639e31c6526ccaebaf56f6ae954b5ea6a132bce31a045d",
         intel: "62d8fa0c49ddc1713db0de2fc7bc54be4cc75902674dc24e7c06a46dac581c43"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
