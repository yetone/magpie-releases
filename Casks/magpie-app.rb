cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6218"
  sha256 arm:   "15d2ca9bacf0f4faafe644110a4b100f15e5681bc7cba28c4df686a4f5e0b2ca",
         intel: "faea02336640bba3fd33f4b8c2dce05b96420e657ec5d72970704e2c104343f0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
