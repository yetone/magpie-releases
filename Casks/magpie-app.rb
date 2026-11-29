cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5096"
  sha256 arm:   "16cf07940cd60c299d0f2c513c337f2e416ad2025dbd83134a8b745656a01604",
         intel: "9362a74a081a4b5367983d54135f411acfda15c8d9d4f6b0aaa0498ce1960009"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
