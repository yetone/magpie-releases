cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6555"
  sha256 arm:   "ff8a280e7c6c95197daf56c5816cf7d9885e8ca5af505ea7f745a2ae2bfafe8a",
         intel: "f97181872b1d27ecdc2c073c76633e9b3a89fe0acd57828c18c248a49b75887f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
