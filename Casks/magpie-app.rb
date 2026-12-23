cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7233"
  sha256 arm:   "43f9642ef87639052ed669e594b252150a073f260d14de9a9c1311613a8a3a82",
         intel: "70c6439193e57f1028c37344fa4453c6cc93294e524d7e6ff7cfc87f714b6a5f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
