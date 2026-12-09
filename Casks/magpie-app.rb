cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6002"
  sha256 arm:   "58aede9d17964ed5924226944835386f754526e004ef04a4ad5686639fcef867",
         intel: "850a18c7e27f8e2ef6f324b38a2adfcf763fd8c55e28d1bca3813ec60f5b437f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
