cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8032"
  sha256 arm:   "b1e86f40985bc4cf9838ec1fb203c8a52be452c9ae25b12e94f730d868496bde",
         intel: "7e016c9589e2c91eb508806c60ea34eba303c438fee27b6ca44b619fe200fa24"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
