cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5488"
  sha256 arm:   "1e05e88fcd2a74c9693deea6649ac5d68994ba3ed0cd141e09e4bcebb8b2da0a",
         intel: "47c2e3feebf3f5c0aad3881c6fb5eadd61816f19d357051ded9dfcb657ec9b6b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
