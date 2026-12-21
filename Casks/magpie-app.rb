cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7028"
  sha256 arm:   "6312931d6c73b70a8d59e2e9f5e885d536f492891e43401a6ddef86a7ff1f949",
         intel: "e80a47333a9fb3d6fba59da3fcad15ad7113ff3453ad294d796e1f27e0f23917"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
