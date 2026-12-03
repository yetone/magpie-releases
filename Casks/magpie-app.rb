cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5539"
  sha256 arm:   "b00bd89b7112335643ad9b186bce02ba6c55fffa58e6090ac7b04d32c7671935",
         intel: "6f41eb9f9a05121ea203101ad9258ca7b22b2812555b7318929b603f7ab6a3ab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
