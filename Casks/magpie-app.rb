cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8241"
  sha256 arm:   "69dab8e1c2d440d76913fb39ac2d00a46f86f3ff55ae7f773f7361b00be9aa0e",
         intel: "57a7edf82857e6440bbcc6f28ae3f9f1dacf7cb6affe5c47989dd01c1c037edb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
