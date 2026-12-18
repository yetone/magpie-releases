cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6707"
  sha256 arm:   "3853dbb77b814ed727647ef13543045f0ceed3de2c97b7d227a4f7228a31add0",
         intel: "e153ac2aa5362d93345f13a542fb66b5c7acf8b1e0ee687cb89223cd3938f3b7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
