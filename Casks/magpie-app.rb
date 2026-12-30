cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8059"
  sha256 arm:   "3a3599138e4e4ba530390efcfd69d1a9beda57625369079e26e8c99a3c780800",
         intel: "00dd30e60a3054447d4ddeaa517739b0111e892ba3d7fdc39f126f1535f4b181"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
