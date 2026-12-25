cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7699"
  sha256 arm:   "14040be068135b0e684a2c3ccdfd4645aa75bcb832b61af4ca49e17f98a1595d",
         intel: "71372de9679b77c83589079939a70e6aefdd65e63547dcaf822ec59b0b8c998e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
