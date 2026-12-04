cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5587"
  sha256 arm:   "182e7f7ec32d69ae4ab68d953ad6ce7d6a610fe59d4e2a5783783f49040d64b7",
         intel: "3115e97717d1255d0b3a59e5ab1ee87668d3f6d375b868266100bc99f4f8c8af"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
