cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6092"
  sha256 arm:   "44cf0b785051e692c326ea85e8a342c3fa806ca222e0ce3aa16361574d3dc89d",
         intel: "c6740da254073e8a18fa4e240e7e0a330bb8029e4c0230c2eda26a73c796be62"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
