cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7738"
  sha256 arm:   "3afca561b6ef4369369901b18c85d4bcbe04f58dbf369b101b4fde07099c9e39",
         intel: "2eef00ddb7865465ad70fdbb133a8fae19351cca5b9e66519eca4284a1eea0c1"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
