cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6620"
  sha256 arm:   "ebbfb4898205b680060b8ce929e66e52141c57c605bf07bdfb0f39fdf00fff0d",
         intel: "c85ff6a3b38caa30e9a3bbb854b764c49ee3ac5f8e44d443e0bc967543e62f64"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
