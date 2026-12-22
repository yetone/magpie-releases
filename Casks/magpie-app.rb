cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7104"
  sha256 arm:   "433ded87da3401edd392e9c254e57a1124cdccaecbc227433bd46fbacbbe89f9",
         intel: "6df35ae32f8f05508feeeb2f64f81f51dcc437022d642db62a51ee35f8ad1837"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
