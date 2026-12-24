cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7522"
  sha256 arm:   "64a2b655f3877fbc0d631d62d26c403ee8b6316427fb8b1ad5b1497a146b0930",
         intel: "d12188ba2594016dd274a2fdf242c37be3b5ac58f02c04ee24fc7ed383971813"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
