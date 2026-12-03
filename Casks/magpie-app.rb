cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5527"
  sha256 arm:   "53f50eda68679355832e2e3b224c7752ec251f22f61021ededd5075b0f8a4e43",
         intel: "82b8eb5d50f8cbe62e639552df0f3dc737eafd048627ba1817c024ade88fce08"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
