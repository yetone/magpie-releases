cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5232"
  sha256 arm:   "4e943a2a21584e9ec48e08780de361c1d957726f16b6f9d2066922ddbe35d0db",
         intel: "ffc05b9f2622b50fcebea079ad4ae2f63f8f69434b3a5e5eaec60a2eccefa8c9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
