cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7461"
  sha256 arm:   "cba5e1c7df54817c742e73e61a1f2e9b4a840d9238aa94b28f9832cbe78ffb24",
         intel: "a95c75273e539ee67c8533211eda837e17f37f33f7779b95c333ace2057ff79f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
