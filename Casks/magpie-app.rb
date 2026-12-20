cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6860"
  sha256 arm:   "e193c089be8659613d06aae067f69f426f2ec2a6b2dccafba07f4c94469545bd",
         intel: "0c6c7e758e2652fdf7ab00474a078c85ebe9c2075966382977c117bbb04e405f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
