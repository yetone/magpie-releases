cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5936"
  sha256 arm:   "5e7fd373f888ca14658b40247f56baa3056af8c4c2c1cc6ae59cd1d900341a7d",
         intel: "13f543a737362a2317194deb4f676a2d4917ce603c85bfd50d2b939c183a7ada"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
