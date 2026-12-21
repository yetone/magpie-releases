cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7038"
  sha256 arm:   "964455ab368b65befc47699437c6016b184f240ef06b6957b0e38ba42e7debb8",
         intel: "64774aa7e62896774361b0780d3f8cbf1905ede5e3e3e68306e2fd1610bbd307"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
