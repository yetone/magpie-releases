cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6537"
  sha256 arm:   "a4dc4fbbdb11cdf56aa3ea94c9372b1cdd5fdcd8b1c94e528ec29ce0594810ed",
         intel: "6d7f8a6132531d00746ee168b04ee3318cb4e3d411720372b2cb6563d6771852"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
