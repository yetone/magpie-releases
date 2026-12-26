cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7778"
  sha256 arm:   "c4932f7705d0d52a4bb986705f5ffd32ab74727eee5cc5a5073a9325805ef4f3",
         intel: "c93ead09fe822db52aaf3cbbfa2eecde0ba40a4883c82d5a91bf6dbe426d4600"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
