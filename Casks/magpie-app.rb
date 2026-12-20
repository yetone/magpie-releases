cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6960"
  sha256 arm:   "4ce805f3243ca251d20c059ebc758e93c845ef834a2097771ab3cc729f3d85ff",
         intel: "e8f2337ef690430497f6bc610a8535245cb5c3d3b2d46001ea4c8062a781f776"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
