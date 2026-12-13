cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6349"
  sha256 arm:   "aaa77ffb1d9e91d4e43d50ecd19f23a0535fe35e4927493b8f5ff4a234e16eb4",
         intel: "7fe2615f33f5c7c4c4ebf3bf179c53e687aea4e51409b24da63bf5c019233c40"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
