cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7034"
  sha256 arm:   "a6cbe1abc2437c21b867a9a3894ad2f7fcb4e5b70269b71582a06973e21eba49",
         intel: "cbb9d8d9c6582b7762f29d8b444da79d63ab5bbe73aa8002bebc27164965c132"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
