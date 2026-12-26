cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7792"
  sha256 arm:   "885403647cc023629a41ab5c7c5301bb35f52998adeb0ee063107af02fe7baf1",
         intel: "a4e25a2636794f6b23d954879f20f86d44aa4210a5b6104344b3d37b2712bfd6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
