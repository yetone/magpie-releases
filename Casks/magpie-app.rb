cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8151"
  sha256 arm:   "8bf3fcbcf13cfd65f56a0fd7ec18b8d90441d7884f31b697629bd07a6630911d",
         intel: "ce0614dfe765d76f5dc28417a081388d60b7996a45a2fea5bcb93bcab15874b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
