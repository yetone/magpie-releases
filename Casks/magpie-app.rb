cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6473"
  sha256 arm:   "3dbdb5c7c218d821a1eacfea3c157cbdacb8bb5c57a39db5bdf2664116c69440",
         intel: "50cfbbcdc9a745f5bb9f33417d462c970347e204429f67febe06ea7701fddca5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
