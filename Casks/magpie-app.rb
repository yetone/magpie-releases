cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5955"
  sha256 arm:   "e6d73043f587173f5841ea7b638e41860c4be980d6761e1be73a605cc319445b",
         intel: "e55229caff428137538eedb2af76a12b14f337f243efc1047ce51ac7902882d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
