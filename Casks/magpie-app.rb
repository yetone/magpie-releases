cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5448"
  sha256 arm:   "6388963b56147ea756bc94d95d1794452063a9d96e1c3e35f3c884c518a952fc",
         intel: "f4e6aa064f068b854eae0743a495f660f9a0f6d0f9a71251b3d080d570e48260"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
