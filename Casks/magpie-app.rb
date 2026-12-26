cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7794"
  sha256 arm:   "7ef0fa407af6c68d6f8e34e3a23449ae28cf611370cedd041b7ecaef0151f05c",
         intel: "6da253e3237c351fd90851dd9f6caea650b6144cef079d74a8e2cfe987c4b27f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
