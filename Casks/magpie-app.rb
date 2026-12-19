cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6780"
  sha256 arm:   "97b1df4f7aaae24b1a26864e4a8cf0f7ea1894cd8cfe89f063f64af1b3225995",
         intel: "a0b008c63fbb58fc5e3f40a776491c3ad436ccd2811bcd7a114637c6b035e737"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
