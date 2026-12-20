cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6925"
  sha256 arm:   "3e6a0deb8d1ec5c6399bb94405b359056e88493240d7d89c00f02eee2553aaaa",
         intel: "234453a46ee615eaf1e80dafb3a8407b365f20b8c3e8e0b7a1de32d95a3b4b0a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
