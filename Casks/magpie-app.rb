cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7934"
  sha256 arm:   "dbecd3370f6b2cde2b012f458270f0cc3a9000bb11aaa3adc5effb943bc20e5e",
         intel: "a1337a43fdd5b399d5db77c4e0f1d439de52d4a9e6697ba297925546e06ba134"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
