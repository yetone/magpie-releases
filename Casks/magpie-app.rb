cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7106"
  sha256 arm:   "c0c8469b909eede4dd29009cbd5c29a1387381a1a5218818f2d7a8acc74b5b91",
         intel: "1aab200cc5604cb0c42751ba7233da44f891d53a30948057bd5719d7814bd9d4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
