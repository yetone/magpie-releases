cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5330"
  sha256 arm:   "9d8baa500d81bf68b7c8de2c5ce2bd6c6bb840f4a78a9d175512779b0623ab9c",
         intel: "3e56df00ef4ab1063f6931e664e054a6ecced3fa95036237f55c2d7f5989d786"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
