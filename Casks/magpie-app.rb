cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6631"
  sha256 arm:   "9e62d490d5fb9666cdcba9ffb4ca94998c885c104a47015cc046192cbf0c8181",
         intel: "002392a3c18424f966f8addc1f86ac6e14e0ebaab63d04246a7c635afc01db58"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
