cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7007"
  sha256 arm:   "a6375323b5de9e0443a83e1a92d704b0ffac21979a3b1f28be2a196390d80331",
         intel: "d3f14a99f1255dae51b5da60f40143eed3a8e1a9af9328d3d35333bca4781b00"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
