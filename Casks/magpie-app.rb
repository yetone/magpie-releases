cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5265"
  sha256 arm:   "919c72fee787bad37e2c95360b5a1dfe2cd9184926d5a55b4cbf700c1708cf87",
         intel: "e76177505f7f1d794eb6326d2482e5cf0b6fd62ad898000107b8df918310a501"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
