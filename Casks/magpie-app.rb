cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7169"
  sha256 arm:   "fe8e27b838be982363f357b4a362b1b4e90023aae81df4ac8135160297dbf816",
         intel: "8fbd8b259a06fef3212d0735e574223418c3e326068406fa6946e5e4266c3f4a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
