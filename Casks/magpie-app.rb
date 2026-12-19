cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6814"
  sha256 arm:   "76f4b95ff3ba53aa4456173f746c842ec1a6d9f06ce031b19785c1786334e12f",
         intel: "6a5e517cc66b6849c47c1bf802fc8e5aca6952c72dd45d39c1c91b118f079a43"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
