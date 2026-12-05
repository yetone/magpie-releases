cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5704"
  sha256 arm:   "83e239aecfb2fa991ae89b2ec83f58fa28ec8035e31336d41acfb35d5d7c20ed",
         intel: "99b390f8a529dfa67c1f0c7e6e984d1975c768059b6fb5ef443527572d6965b3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
