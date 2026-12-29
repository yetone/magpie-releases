cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7972"
  sha256 arm:   "289fa3f40580608a77012fcd2078275db86fb4759676eaf1498417384a9dcd62",
         intel: "a46ddeb37d2b12e061488584fdf2d5db056b3e755f6f1d92ffad11be45cd4b4c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
