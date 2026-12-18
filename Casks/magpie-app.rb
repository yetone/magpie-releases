cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6705"
  sha256 arm:   "e59684873fff5970481149c8510d3cbdff477a1ea0e7407978d52b8ab37a929c",
         intel: "f751b6eb3e4dbae441458d84e3b662f3a17a3f891bce126bf6d59d8b92bddf8e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
