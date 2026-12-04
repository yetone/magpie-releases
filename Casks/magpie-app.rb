cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5622"
  sha256 arm:   "283ecdd8a0505c447202ee1b84779e5872cd2de060661e800ea4ee6c7cdf95c9",
         intel: "a75111b45c1930a9182ed7371ad2bf63a11ae4512a34093505473e0b94847524"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
