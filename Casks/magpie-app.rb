cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7030"
  sha256 arm:   "ad91266e3e0bba8f928dec0417ad57779578c8af5333ecda4b77245e7a6898f3",
         intel: "a561ccc2ab5e6657fdcc9162745967febac7f7b213ea7aa3b5ccb2dc00412a9e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
