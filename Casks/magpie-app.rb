cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7086"
  sha256 arm:   "0c1d693921bd034a4183648b8c19d66daa53f64f1b0c9804c575ebc492507116",
         intel: "3bc69f392c32ea2a967c1775b5d124b33d6018821d45b21fd08d22ed9f24636f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
