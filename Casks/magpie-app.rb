cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7118"
  sha256 arm:   "778ea53da2ff649740c1aee61aec7ce20fdf446a4d4e45c66c929121701f962b",
         intel: "645e6088da359e38507677491b1a3c82b4d73751840f8d9e7a1f5b2995cabfcb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
