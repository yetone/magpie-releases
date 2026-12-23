cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7280"
  sha256 arm:   "ba2bdad8dadec55f6e7ba6128e091c4ba0471829187c7113a5e5c75c61d7c51f",
         intel: "2a682b103280390f5ea60c5057ef3d2a839e6427952cc7c3c27c7f0f25bf92cd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
